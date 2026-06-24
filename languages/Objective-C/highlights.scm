[
  "#define"
  "#elif"
  "#else"
  "#endif"
  "#if"
  "#ifdef"
  "#ifndef"
  "#import"
  "#include"
] @keyword

[
  "@autoreleasepool"
  "@class"
  "@dynamic"
  "@end"
  "@implementation"
  "@interface"
  "@optional"
  "@property"
  "@protocol"
  "@required"
  "@selector"
  "@synthesize"
] @keyword

[
  "break"
  "case"
  "continue"
  "default"
  "do"
  "else"
  "for"
  "if"
  "return"
  "switch"
  "while"
] @keyword.control

[
  "BOOL"
  "Class"
  "IMP"
  "SEL"
  "id"
] @type.builtin

(string_literal) @string
(char_literal) @string
(number_literal) @number
(comment) @comment
(identifier) @variable
(field_identifier) @property
(type_identifier) @type

(class_interface name: (identifier) @type)
(class_implementation name: (identifier) @type)
(method_definition ["-" "+"] @keyword.function)
(method_declaration ["-" "+"] @keyword.function)
(message_expression method: (identifier) @function.method.call)
