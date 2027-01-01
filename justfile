set default-list
set quiet
set unstable
set lists

template_documentation := "docs/templates-docs.typ"
example_directory := "examples"
examples := "examples/src/*.typ"
font_directory := "fonts"

[private]
check-deps +$deps:
    #!/bin/sh
    set -e

    missing=""
    for dep in $deps; do
        if ! which "$dep" > /dev/null 2>&1; then
            missing="${missing:+$missing, }$dep"
        fi
    done

    if [ -n "$missing" ]; then
        echo "missing required tool(s): $missing" >&2
        exit 1
    fi

# Install or uninstall the fonts locally for the current user
[arg("uninstall", long, flag)]
install-fonts uninstall:
    #!/bin/sh
    set -e

    if [ -z '{{ uninstall }}' ]; then
        fonts/install
    else
        fonts/install uninstall
    fi

# Clean non-tracked output
clean:
    just check-deps tt
    tt util clean

# Compile a file, with an optional output
[arg('verbose', long, short, flag)]
compile verbose input output='':
    #!/bin/sh
    set -e

    just check-deps typst
    if [ -n '{{ verbose }}' ]; then
        echo 'Compiling {{ input }}...'
    fi
    typst compile \
        --root . \
        --font-path '{{ font_directory }}' \
        '{{ input }}' {{ output }} \
        > /dev/null

# Run some (or all) tytanic tests
[arg('tests', long='test', short, multiple, help="Runs the specified test")]
[arg('all', long, short, flag, help="Runs all tests")]
test all *tests:
    #!/bin/sh
    set -e

    just check-deps tt
    if [ -z '{{ all }}' ] && [ -z '{{ tests }}' ]; then
        tests="$(just pick-tests)";
    fi
    if [ -n '{{ tests }}' ]; then
        tests='{{ tests }}'
    fi
    tt run \
        --no-fail-fast \
        --font-path '{{ font_directory }}' \
        -- $tests

# Bless the output of some (or all) tests
[arg('tests', long='test', short, multiple, help="Runs the specified test")]
[arg('all', long, short, flag, help="Runs all tests")]
bless all *tests:
    #!/bin/sh
    set -e

    just check-deps tt
    if [ -z '{{ all }}' ] && [ -z '{{ tests }}' ]; then
        tests=$(just pick-tests -e 'persistent()');
    fi
    if [ -n '{{ tests }}' ]; then
        tests='{{ tests }}'
    fi
    tt update \
        --font-path '{{ font_directory }}' \
        -- $tests

[private]
pick-tests *args:
    just check-deps jq fzf
    tt list {{ quote(args) }} --json | jq -r '.[].test.id' | fzf --multi --reverse

# Update the documentation
update-documentation:
    echo 'Building the {{ template_documentation }} documentation...'
    just compile '{{ template_documentation }}'

# Update the examples from the tests
update-examples:
    #!/bin/sh
    set -e

    package_version=$(sed -n 's|^version = "\(.*\)"$|\1|p' typst.toml)

    # Copy the examples from the tests to the root examples directory and adjust the imports
    for test in tests/documents/*/example/full/; do
        document_type="$(basename "$(dirname "$(dirname "$test")")")"
        sed "s|/src/lib.typ|@preview/dsek:$package_version|g" \
            "$test/test.typ" \
            > "examples/src/$document_type.typ"
    done

    # Compile all examples in the root examples directory to tracked PDFs
    for file in {{ examples }}; do
        just build-example "$file"
    done

# Compile an example in the root examples directory to a tracked PDF
[private]
build-example example:
    echo 'Building the {{ file_stem(example) }} example...'
    just compile '{{ example }}' '{{ example_directory / file_stem(example) }}'.pdf
