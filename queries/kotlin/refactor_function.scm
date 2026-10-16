; `fun f(a: Int, b: Int): Int { ... }`
; `","` instead of `(parameter)*` keeps all the args in one match.
; Empty bodies (`fun f() {}`) aren't supported.
(([
  (line_comment)
  (multiline_comment)
]* @function.comment)
  .
  (function_declaration
    (function_value_parameters
      ((parameter
        (simple_identifier) @function.arg)
        (","
          (parameter
            (simple_identifier) @function.arg))*)?)
    (function_body
      (statements) @function.body)) @function)

; `fun f(a: Int) = a * 2`
; `= expr` is an empty body plus an implicit `return expr`.
(([
  (line_comment)
  (multiline_comment)
]* @function.comment)
  .
  (function_declaration
    (function_value_parameters
      ((parameter
        (simple_identifier) @function.arg)
        (","
          (parameter
            (simple_identifier) @function.arg))*)?)
    (function_body
      "="
      (_) @return.value) @function.body @return) @function)

; `return a`
(jump_expression
  "return"
  (_)? @return.value) @return
