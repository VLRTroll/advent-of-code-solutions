package Day3;
use strict;
use warnings;
use List::Util qw(all min);

sub run {
    open(my $input,  "<",  "day_3/input.txt")  or die "Can't open input.txt: $!";

    my @lines = <$input>;

    my $rows = @lines;
    my $cols = length $lines[0] ? $rows : 0;
    my $tree_map = read_tree_map(\@lines);
    
    print '* Part 1: ', part1($tree_map, $rows, $cols), "\n";
    print '* Part 2: ', part2($tree_map, $rows, $cols), "\n";
}

sub read_tree_map {
    my ($lines) = @_;

    my %tree_map = ();

    my $index = 0;
    for my $line (@$lines) {
        for my $position (split(//, $line =~ s/^\s+|\s+$//gr)) {
            $tree_map{$index} = 1 if $position eq '#';
            $index += 1;
        }
    }

    return \%tree_map;
}

sub part1 {
    my ($tree_map, $rows, $cols) = @_;
    my $count_squares = 0;

    for my $position (keys %$tree_map) {
        my $i = int($position / $rows);
        my $j = $position % $rows;
        my $max_size = min($rows - $i - 1, $cols - $j - 1);
        for my $s (1..$max_size) {
            my $is_square = (
                    exists $$tree_map{$position + $s}
                and exists $$tree_map{$position + $s * $cols}
                and exists $$tree_map{$position + $s * ($cols + 1)}
            );
            $count_squares += $is_square;
        }
    }

    return $count_squares;
}

sub part2 {
    my ($tree_map, $rows, $cols) = @_;
    my $count_squares = 0;

    for my $position (sort { $a <=> $b } keys %$tree_map) { # top point
        my $i = int($position / $rows);
        my $j = $position % $rows;
        my $max_size = $rows - $i - 1; # bottom point
        for my $s (1..$max_size) { # square size
            for my $k (0..$s-1) { # square rotation
                my $valid_position = ($j >= $k and $cols - $j - 1 >= $s - $k); # left-right bounds
                my $is_square = (
                        $valid_position
                    and exists $$tree_map{$position + $k * $cols + $s - $k}
                    and exists $$tree_map{$position + $s * $cols + $s - 2 * $k}
                    and exists $$tree_map{$position + ($s - $k) * $cols - $k}
                );
                $count_squares += $is_square;
            }
        }
    }

    return $count_squares;
}

1;