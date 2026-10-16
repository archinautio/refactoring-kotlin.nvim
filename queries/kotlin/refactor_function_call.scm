; `f(a, b)`, `obj.f(a, b)`
; `@function_call` is only the callee, so `println(f(a))` isn't a call to `f`.
; Whole `value_argument`s, so named args arrive as `name = value`.
(statements
  (call_expression
    [
      (simple_identifier) @function_call.name @function_call
      (navigation_expression
        (navigation_suffix
          (simple_identifier) @function_call.name @function_call))
    ]
    (call_suffix
      (value_arguments
        ((value_argument) @function_call.arg
          (","
            (value_argument) @function_call.arg)*)?))) @function_call.outside)

; `val x = f(a, b)`, `val x = obj.f(a, b)`
(property_declaration
  (variable_declaration
    (simple_identifier) @function_call.return_value)
  (call_expression
    [
      (simple_identifier) @function_call.name @function_call
      (navigation_expression
        (navigation_suffix
          (simple_identifier) @function_call.name @function_call))
    ]
    (call_suffix
      (value_arguments
        ((value_argument) @function_call.arg
          (","
            (value_argument) @function_call.arg)*)?)))) @function_call.outside

; `println(f(a))`, `obj.f(a) + 1`, `x = f(a)`, `fun g() = f(a)`
; Only the call is replaced; `kotlin.lua` reads the args and inserts the body above.
((call_expression
  [
    (simple_identifier) @function_call.name @function_call
    (navigation_expression
      (navigation_suffix
        (simple_identifier) @function_call.name @function_call))
  ]
  (call_suffix)) @function_call.outside
  (#not-has-parent? @function_call.outside statements property_declaration))
