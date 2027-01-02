function load_data(::Symbol; ::Int) :: Tuple
# <- @keyword.function
#        ^ @function
#                 ^ @punctuation.bracket
#                  ^^ @operator
#                    ^ @type.builtin
#                          ^ @punctuation.delimiter
#                            ^^ @operator
#                              ^^^ @type.builtin
#                                 ^ @punctuation.bracket
#                                   ^^ @operator
#                                      ^ @type.builtin
    dataset = CIFAR10(; Tx = Float32, split = split)
#   ^^^^^^^ @variable
#           ^ @operator
#             ^ @function.call
#                          ^ @operator
#                            ^ @type.builtin
    X = reshape(dataset.features[:, :, :, begin:n_obs], :, n_obs) # flattening the image pixels
#                                         ^^^^^ @variable.builtin
    y = categorical2onehot(dataset.targets[begin:n_obs], N_LABELS)
#                                          ^^^^^ @variable.builtin
    return X, y
#   ^^^^^^ @keyword.return
end
# <- @keyword.function

g(x::T where T, ::S where S) = x
#    ^ @type
#            ^ @type
#                 ^ @type
#                         ^ @type

double(x) = 2x
# <- @function
half(x::Int)::Float64 = div(x, 2)
# <- @function
#                       ^^^ @function.call
