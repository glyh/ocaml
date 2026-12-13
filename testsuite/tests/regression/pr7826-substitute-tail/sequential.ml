(* TEST
   native-compiler;
   no-flambda;
   timeout = "60";
   readonly_files = "gen.ml check.ml";
   setup-ocamlopt.byte-build-env;
   program = "${test_build_directory}/gen";
   all_modules = "gen.ml";
   ocamlopt.byte;
   program = "${test_build_directory}/check";
   all_modules = "check.ml";
   ocamlopt.byte;
   program = "${test_build_directory}/sequential";
   all_modules = "sequential.ml";
   flags = "-w -26 -pp ${test_build_directory}/gen -dprofile";
   ocamlopt.byte;
   script = "${test_build_directory}/check ${test_build_directory_prefix}/ocamlopt.byte/ocamlopt.byte.output";
   script;
   output = "${test_build_directory}/program-output";
   stdout = "${output}";
   reference = "${test_source_directory}/sequential.reference";
   run;
   check-program-output;
*)
(* This file is empty on purpose: [gen.ml] is used as the preprocessor (-pp),
   and it prints the program compiled below.

   gen.ml prints a chain of 8000 sequential [let rec] groups, each in the body
   of the previous one, with the tail calling the first.  Compiling that is
   linear in the nesting depth once a group's members are read through their
   block where they are used, and quadratic while the translated tail is
   rewritten once per enclosing group: the generate phase allocates about 1 GB
   here, against about 39 GB without the fix, so check.ml asserts on that
   allocation (see #7826).

   The timeout is a hang guard, not the oracle -- the allocation is the
   assertion, because it does not depend on how fast the machine is.

   Gated no-flambda (flambda takes a different closure path) and to the native
   compiler: ocamlc has its own copy of this pass and is a separate site.
*)
