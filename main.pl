use strict;
use warnings;

my %solutions_registry = ();
for my $i (1..12) {
    my $path = "./day_$i/2026_$i.pm";
    if (-e $path) { # check if path exists
        require $path;
        $solutions_registry{$i} = do { no strict 'refs'; \&{"Day${i}::run"} };
    }
}

my $day = <STDIN>;

unless ($solutions_registry{$day}) {
    die "** No solutions found for Day $day **\n";
}

print "[Day $day]\n";
$solutions_registry{$day}();
