my $sql = <<SQL;
SELECT a FROM b;
SQL
# <- !@perl
#      ^ @sql
$sql =~ s/a+/uc($1)/e;
#            ^^ @perl

=head1 NAME

Test - a test

=cut
# <- @pod
