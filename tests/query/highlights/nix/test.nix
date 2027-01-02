{
  func1 = param: builtins.readFile param;
  # ^ @function
        # ^ @variable.parameter
                # ^ @variable.builtin
                         # ^ @function.builtin
  func2 = { p1, p2 }: p2;
  # ^ @function
          # ^ @variable.parameter
  readFile' = readFile;
              # ^ @function.builtin
  x = func1 ./path/to/file.nix;
# ^ @property
      # ^ @function.call
              # ^ @string.special.path
  hi = if true then 9 else throw "an error ${here + "string"}";
                           # ^ @function.builtin
                                  # ^ @string
                                             # ^ @variable
                                                     # ^ @string
  unclosed = /* bash */ "echo 'open ${x}";
  separate = /* bash */ "ls ${y}";
                       # ^ @function.call
  joined = /* bash */ "echo 'one ${z} two'; ls";
                                    # ^ @string
                                          # ^ @function.call
}
