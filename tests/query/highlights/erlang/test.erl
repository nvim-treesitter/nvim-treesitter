-module(test).
%^^^^^^ @keyword.type
%       ^^^^ @module
-export([add/2]).
%^^^^^^ @keyword.import
%        ^^^ @function
%            ^ @number

-define(LIMIT, 10).
%^^^^^^ @keyword.directive.define
%       ^^^^^ @constant.macro
%              ^^ @number

add(X, Y) when X > 1.5, is_integer(Y) ->
% <- @function
%   ^ @variable
%         ^^^^ @keyword.conditional
%                  ^^^ @number.float
%                       ^^^^^^^^^^ @function.call
    case X of
%   ^^^^ @keyword.conditional
%          ^^ @keyword.conditional
        ok -> io:format("~p\n", [Y]);
%       ^^ @string.special.symbol
%          ^^ @punctuation.delimiter
%                ^^^^^^ @function.call
%                       ^^^^^^ @string
        true -> ?LIMIT
%       ^^^^ @boolean
%                ^^^^^ @constant.macro
    end.
%   ^^^ @keyword.conditional

person() -> #person{status = ok}.
%           ^^^^^^^ @type
%                   ^^^^^^ @variable.member
%                            ^^ @string.special.symbol

-callback init(Args :: term()) -> ok.
% <- @keyword
%         ^^^^ @function

bits(X, Y) -> X band Y bsl 1.
%               ^^^^ @keyword.operator
%                      ^^^ @keyword.operator
