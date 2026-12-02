package Day1;
use strict;
use warnings;

sub run {
    open(my $input, "<", "day_1/input.txt") or die "Can't open input.txt: $!";

    my %id_frequencies = ();

    while (my $id = <$input>) {
        $id_frequencies{int $id} += 1;
    }

    print '* Part 1: ', part1(\%id_frequencies), "\n";
    print '* Part 2: ', part2(\%id_frequencies), "\n";
}

sub part1 {
    my $id_frequencies = shift(@_);
    my @most_frequent_ids = sort { $$id_frequencies{$b} <=> $$id_frequencies{$a} } keys %$id_frequencies;
    return $most_frequent_ids[0] * $most_frequent_ids[1] * $most_frequent_ids[2];
}

sub part2 {
    my $id_frequencies = shift(@_);
    my @least_frequent_ids = sort { $$id_frequencies{$a} <=> $$id_frequencies{$b} } keys %$id_frequencies;
    return $least_frequent_ids[0] * $least_frequent_ids[1] * $least_frequent_ids[2];
}

1;