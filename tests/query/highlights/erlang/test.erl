-module(test).
%^^^^^^ @keyword.import
%       ^^^^ @module
-export([add/2]).
%^^^^^^ @keyword.import
%        ^^^ @function
%            ^ @number

-define(LIMIT, 10).
%^^^^^^ @keyword.directive
%       ^^^^^ @constant.macro
%              ^^ @number

add(X, Y) when X > 1.5, is_integer(Y) ->
% <- @function
%   ^ @variable
%         ^^^^ @keyword.conditional
%                  ^^^ @number.float
%                       ^^^^^^^^^^ @function
    case X of
%   ^^^^ @keyword.conditional
%          ^^ @keyword.conditional
        ok -> io:format("~p\n", [Y]);
%       ^^ @constant
%          ^^ @punctuation.delimiter
%                ^^^^^^ @function
%                       ^^^^^^ @string
        true -> ?LIMIT
%       ^^^^ @boolean
%                ^^^^^ @constant.macro
    end.
%   ^^^ @keyword.conditional
