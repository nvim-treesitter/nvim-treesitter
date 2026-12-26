#!/usr/bin/env perl
use strict;
use warnings;

my %config = (
    name  => 'example',
    tags  => [
        'a',
        'b',
    ],
    nested => {
        value => 1,
    },
);

sub area {
    my ($self, %args) = @_;
    if ($args{radius} < 0) {
        die sprintf(
            "negative radius: %s",
            $args{radius},
        );
    } elsif ($args{radius} == 0) {
        return 0;
    } else {
        return 3.14 * $args{radius} ** 2;
    }
}

foreach my $tag (@{ $config{tags} }) {
    print "$tag\n"
        unless $tag eq 'b';
}

my @squares = map {
    $_ * $_
} grep {
    $_ % 2 == 0
} 1 .. 10;

my $text = <<"END";
  heredoc content
    stays as it is
END

print <<~EOT;
    indented heredoc
    EOT

my $result = $config{nested}
    ->{value};

while (my $line = <STDIN>) {
    chomp $line;
    next unless $line =~ m{
        ^ \s* (\w+)
    }x;
    print $1;
}

=pod

=head1 NAME

  example - documentation is not touched

=cut

1;
