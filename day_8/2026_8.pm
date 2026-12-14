package Day8;
use strict;
use warnings;
use POSIX qw(ceil);

sub run {
    open(my $input,  "<",  "day_8/input.txt")  or die "Can't open input.txt: $!";
    
    my @lines = map { $_ =~ s/^\s+|\s+$//gr } <$input>;
    my ($seed, $start, $length) = @{read_password_info(\@lines)};
    
    print '* Part 1: ', part1($seed, $start, $length), "\n";
    print '* Part 2: ', part2($seed, $start + 1e14, $length), "\n";
}

sub read_password_info {
    my ($lines) = @_;

    my ($seed, $start, $length) = (0, 0, 0);

    for (@$lines) {
        if ($_ =~ /^Seed: (\w+)$/) { $seed = $1; }
        if ($_ =~ /^Password start: (\d+)$/) { $start = int $1; }
        if ($_ =~ /^Password length: (\d+)$/) { $length = int $1; }
    }

    return [$seed, $start, $length]
}

sub part1 {
    my ($seed, $start, $length) = @_;
    my $n = length $seed;

    return join('', map { substr($seed, index($start + $_ - 1, $n) - 1, 1) } (1..$length));
}

sub part2 {
    my ($seed, $start, $length) = @_;
    my $n = length $seed;

    return join('', map { substr($seed, index($start + $_ - 1, $n) - 1, 1) } (1..$length));
}

sub index {
    my ($i, $n) = @_;

    if ($i <= $n) { return $i; }

    my $m = ceil((sqrt(1 + 8 * ($i - $n)) - 1) / 2);
    my $triag_m = int(($m + 1) * $m / 2);
    my $j = $m + $triag_m - ($i - $n);
    return index($j, $n);
}

1;