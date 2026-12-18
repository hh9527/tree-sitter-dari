; General captures come first; later context-specific rules refine them.
(identifier) @variable
(scoped_identifier (identifier) @namespace)
((scoped_identifier (identifier) @type) (#match? @type "^[A-Z]"))
((scoped_identifier (identifier) @constant .) (#match? @constant "^[A-Z]"))
["type" "data" "report" "answer" "if" "else" "let" "do"] @keyword
["query_remote" "context" "tree" "as" "lookup" "convert" "from_union" "union_all"] @function.macro
(typed_call "union_all" @function.macro)
(unwrap_or_pipe ["unwrap_or" "or"] @function.call)
(comment) @comment
(string) @string
(escape_sequence) @constant.character.escape
(number) @number
(boolean) @constant.builtin.boolean
(null) @constant.builtin

; Qualified paths use namespaces for snake_case segments, types and variants
; for PascalCase segments. More specific syntactic contexts follow below.
(type_declaration name: (identifier) @type.definition)
(type_identifier (identifier) @type)
(type_identifier (scoped_identifier (identifier) @type .))
"Schema" @type.builtin
(data_declaration name: (identifier) @variable.definition)
(let_declaration name: (identifier) @variable.definition)
(postfix_binding name: (identifier) @variable.definition)
(report_declaration name: (identifier) @variable.definition)
(call_expression function: (identifier) @function.call)
(call_expression function: (scoped_identifier (identifier) @function.call .))
((call_expression function: (identifier) @constructor) (#match? @constructor "^[A-Z]"))
((call_expression function: (scoped_identifier (identifier) @constructor .)) (#match? @constructor "^[A-Z]"))
(member_expression property: (identifier) @variable.other.member)
(pair key: (identifier) @variable.other.member)
(shorthand_property (identifier) @variable.other.member)
(schema_field name: (identifier) @variable.other.member)
((node tag: (tag_name) @tag) (#match? @tag "^[a-z]"))
((node tag: (tag_name) @constructor) (#match? @constructor "^[A-Z]"))
(attribute name: (identifier) @attribute)
["=" "|>" "::" "&" "||" "&&" "==" "!=" "in" "not_in" "<" ">" "<=" ">=" "+" "-" "*" "/" "%" "!"] @operator
["(" ")" "[" "]" "{" "}"] @punctuation.bracket
["," ";" ":" "."] @punctuation.delimiter
"Some" @constructor
(if_node binding: (identifier) @variable.parameter)

"$" @variable.builtin
(projection_expression field: (identifier) @variable.other.member)

"?" @operator
