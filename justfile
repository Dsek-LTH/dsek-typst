set default-list
set quiet

template_documentation := "docs/templates-docs.typ"
example_directory := "examples"
examples := "examples/src/*.typ"
font_directory := "fonts"
source_directory := "src"

# Install the fonts locally for the current user
install-fonts:
    fonts/install

# Uninstall the fonts as installed by `install-fonts`
uninstall-fonts:
    fonts/install uninstall

# Clean non-tracked output
clean:
    tt util clean

# Compile check all files and run all tests
test: compile-source-files compile-documentation tytanic

# Make sure all source files compile
[private]
compile-source-files:
    #!/bin/sh
    set -e

    for file in $(find {{ source_directory }} -name '*.typ'); do
        just compile-source-file "$file"
    done

# Make sure the documentation compiles
[private]
compile-documentation:
    just compile-source-file '{{ template_documentation }}'

# Make sure a specific source file compiles
[private]
compile-source-file file:
    echo 'Compiling {{ file }}...'
    just compile '{{ file }}' -

# Compile a file, with an optional output
[private]
compile input output='':
    typst compile \
        --root . \
        --font-path '{{ font_directory }}' \
        '{{ input }}' {{ output }} \
        > /dev/null

# Run some (or all) tytanic tests
tytanic *tests:
    tt run \
        --no-fail-fast \
        --font-path '{{ font_directory }}' \
        -- {{ tests }}

# Bless the output of some (or all) tests
bless *tests:
    tt update \
        --font-path '{{ font_directory }}' \
        -- {{ tests }}

# Update the examples from the tests
update-examples: copy-examples build-examples

# Copy the examples from the tests to the root examples directory and adjust the imports
[private]
copy-examples:
    #!/bin/sh
    set -e

    package_version=$(sed -n 's|^version = "\(.*\)"$|\1|p' typst.toml)

    for test in tests/documents/*/example/full/; do

        document_type="$(basename "$(dirname "$(dirname "$test")")")"

        sed "s|/src/lib.typ|@preview/dsek:$package_version|g" \
            "$test/test.typ" \
            > "examples/src/$document_type.typ"
    done

# Compile all examples in the root examples directory to a tracked PDFs
[private]
build-examples:
    #!/bin/sh
    set -e

    for file in {{ examples }}; do
        just build-example "$file"
    done

# Compile an example in the root examples directory to a tracked PDF
[private]
build-example example:
    echo 'Building the {{ file_stem(example) }} example...'
    just compile '{{ example }}' '{{ example_directory / file_stem(example) }}'.pdf

# Update the documentation
update-documentation:
    echo 'Building the {{ template_documentation }} documentation...'
    just compile '{{ template_documentation }}'
