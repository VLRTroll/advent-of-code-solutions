package Day2;
use strict;
use warnings;

sub run {
    open(my $input,  "<",  "day_2/input.txt")  or die "Can't open input.txt: $!";

    my $program = <$input>;
    $program =~ s/^\s+|\s+$//g; # trim

    print '* Part 1: ', part1($program, 'roygbv'), "\n";
    print '* Part 2: ', part2($program, 'roygbv'), "\n";
}

sub part1 {
    my($program, $color_pattern) = @_;
    
    my $pattern_size = length $color_pattern;
    my $current_color = 0;
    my $total_distance = 0;
    
    foreach my $next_color (split('', $program)) {
        $next_color = index($color_pattern, $next_color);
        my $distance = ($pattern_size + $next_color - $current_color) % $pattern_size;
        $total_distance += ($distance or $pattern_size);
        $current_color = $next_color;
    }

    return $total_distance;
}

sub part2 {
    my($program, $color_pattern) = @_;

    my %color_frequencies = ();
    foreach my $color (split('', $program)) {
        $color_frequencies{$color} += 1;
    }

    my $pattern_size = length $color_pattern;
    my $current_color = $pattern_size;
    my $total_distance = $pattern_size * $color_frequencies{substr($color_pattern, 0, 1)};

    for my $color (1..$pattern_size - 1) {
        $color = $pattern_size - $color;
        my $color_frequency = $color_frequencies{substr($color_pattern, $color, 1)};
        if ($color_frequency) {
            $total_distance += $pattern_size * ($color_frequency) - ($current_color - $color);
            $current_color = $color;
        }
    }
    
    return $total_distance;
}

1;