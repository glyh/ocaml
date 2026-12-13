(* Used as the preprocessor of sequential.ml (ocamlopt -pp), which is why it
   ignores its argument: the preprocessor's output replaces that file.  It
   prints a chain of [n] sequential [let rec] groups -- each one in the body of
   the previous -- with the tail calling the first.  That is the shape whose
   compilation was quadratic in the nesting depth, because the closure pass
   rewrote the whole translated tail once per enclosing group (see #7826). *)

let n = 8000

let () =
  ignore Sys.argv.(1);
  print_string "let f x =\n";
  for i = 0 to n - 1 do Printf.printf "let rec g%d y = x + y in\n" i done;
  print_string "g0 x\n";
  print_string "let () = print_int (f 0); print_newline ()\n"
