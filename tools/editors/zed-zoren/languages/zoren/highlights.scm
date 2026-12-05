; Tree-sitter highlights query for Zoren (.zor, .zoren)

[
  "flow" "model" "enum" "ability" "grant" "bind" "flex"
  "bring" "as" "use" "open" "actor" "chamber" "extern" "ABI"
  "comptime" "compute_kernel" "accel"
] @keyword

[
  "if" "else" "assess" "case" "repeat" "while" "for" "in"
  "break" "continue" "deliver" "divert" "diverges" "catch" "ensure"
  "async" "await" "spawn"
] @keyword.control

[
  "|>" "->" "::" "==" "!=" "<=" ">=" "<" ">"
  "&&" "||" "!" "&" "|" "^" "~" "<<" ">>"
  "+" "-" "*" "/" "%" "=" "+=" "-=" "*=" "/=" "%="
  "&=" "|=" "^=" "<<=" ">>=" "??" "?" ".."
] @operator

(boolean) @boolean
(comment) @comment
(string) @string
(number) @constant.numeric
