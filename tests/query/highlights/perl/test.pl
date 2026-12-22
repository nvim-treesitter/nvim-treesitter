package My::App;
# <- @keyword.type
#       ^^^^^^^ @type

use strict;
# <- @keyword.import

my $limit = 10;
# <- @keyword
#  ^^^^^^ @variable
#         ^ @operator
#           ^^ @number
my @items = (1.5, 'a');
#  ^^^^^^ @variable
#            ^^^ @number
#                 ^^^ @string

sub add {
# <- @keyword.function
#   ^^^ @function
    my ($x, %opts) = @_;
#       ^^ @variable
#           ^^^^^ @variable
    foreach my $i (@items) {
#   ^^^^^^^ @keyword.repeat
        if ($i eq 'a' && defined $x) {
#       ^^ @keyword.conditional
#              ^^ @keyword.operator
#                     ^^ @operator
#                        ^^^^^^^ @function.builtin
            print "a\n";
#           ^^^^^ @function.builtin
#                 ^^ @string
#                   ^^ @string.escape
        }
    }
    $x->run(1) unless $x =~ /^a+$/;
#       ^^^ @function.method.call
#              ^^^^^^ @keyword.conditional
#                        ^^ @operator
    return add($x);
#   ^^^^^^ @keyword.return
#          ^^^ @function.call
}
