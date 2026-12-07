package Day4;
use strict;
use warnings;
use List::Util qw(reduce);

sub run {
    open(my $input,  "<",  "day_4/input.txt")  or die "Can't open input.txt: $!";

    my @bar_codes = map { $_ =~ s/^\s+|\s+$//gr } <$input>;
    
    print '* Part 1: ', part1(\@bar_codes), "\n";
    print '* Part 2: ', part2(\@bar_codes), "\n";
}

sub part1 {
    my ($bar_codes) = @_;
    return reduce { $a + bar_code_cost(\$b) } 0, @$bar_codes;
}

sub part2 {
    my ($bar_codes) = @_;
    return bar_code_cost(\join('', @$bar_codes));
}

sub bar_code_cost {
    my ($bar_code) = @_;
    my @colors = split(//, $$bar_code);
    my $n = @colors;

    for my $i (1..$n - 1) { # número de instruções
        if (check_instructions(\@colors, $n, $i)) {
            return $i;
        }
    }

    return length $$bar_code;
}

sub check_instructions {
    my ($colors, $n, $i) = @_;

    for my $j (0..$i - 1) { # posição inicial
        my $color = $$colors[$j];
        my $k = $j + $i;
        while ($k < $n) {
            my $new_color = $$colors[$k];
            $k += $i;

            if ($new_color eq '?') { next; }
            if ($color eq '?') { $color = $new_color; next; }
            if ($color ne $new_color) { return 0; }
        }
    }

    return 1;
}

1;