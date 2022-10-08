TranslateCmiHex:
    debug: false
    type: procedure
    definitions: input
    script:
        - if <[input].if_null[null]> == null:
            - determine <empty>
        - determine <[input].replace_text[regex:\{(#[0-9a-fA-F]{3}([0-9a-fA-F]{3})?)\}].with[&$1]>
