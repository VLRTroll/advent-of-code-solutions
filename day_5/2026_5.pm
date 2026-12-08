package Day5;
use strict;
use warnings;
use List::Util qw(reduce);

sub run {
    open(my $input,  "<",  "day_5/input.txt")  or die "Can't open input.txt: $!";
    
    my $buttons_fn = read_buttons(<$input>);
    
    print '* Part 1: ', part1($buttons_fn), "\n";
    print '* Part 2: ', part2($buttons_fn), "\n";
}

sub read_buttons {
    my ($input) = @_;
    
    my %buttons_fn = (
        append => [],
        multiply => [],
        divide => [],
        swap => [],
        oct => [],
        bksp => []
    );

    for (split(' ', $input)) {
        if (/^\[(\d)\]$/) {
            my $A = $1;
            push(@{$buttons_fn{append}}, sub { shift() * 10 + $A });
        }
        elsif (/^\[\*(\d)\]$/) {
            my $A = $1;
            push(@{$buttons_fn{multiply}}, sub { shift() * $A });
        }
        elsif (/^\[\/(\d)\]$/) {
            my $A = $1;
            push(@{$buttons_fn{divide}}, sub { int(shift() / $A) });
        }
        elsif (/^\[(\d)->(\d)\]$/) {
            my $A = $1; my $B = $2;
            push(@{$buttons_fn{swap}}, sub { shift() =~ s/$A/$B/gr });
        }
        elsif (/^\[oct\]$/) {
            push(@{$buttons_fn{oct}}, sub { sprintf("%o", shift()) });
        }
        elsif (/^\[bksp\]$/) {
            push(@{$buttons_fn{bksp}}, sub { int(shift() / 10) });
        }
        else {
            die "Unrecognized button \n";
        }
    }

    return \%buttons_fn;
}

sub part1 {
    my ($buttons_fn) = @_;

    my %results = (0 => 1);

    # press buttons 1 time
    for (keys %results) {
        for my $fn (@{$buttons_fn->{append}}) {
            $results{int $fn->($_)} += 1;
        }
        for my $fn (@{$buttons_fn->{swap}}) {
            $results{int $fn->($_)} += 1;
        }
    }

    for (1..2) { # press buttons 2 more times
        for (keys %results) {
            for my $fn_type (keys %$buttons_fn) {
                for my $fn (@{$buttons_fn->{$fn_type}}) {
                    $results{int $fn->($_)} += 1;
                }
            }
        }
    }

    return reduce { $a + $b } 0, keys %results;
}

sub part2 {
    my ($buttons_fn) = @_;

    # DFS
    my %results = (0 => 1);
    my @new_numbers = (0);
    
    while (@new_numbers) {
        my $number = pop(@new_numbers);

        for my $fn_type (keys %$buttons_fn) {
            for my $fn (@{$buttons_fn->{$fn_type}}) {
                my $result = int $fn->($number);
                if ($result < 10000 and not $results{$result}) {
                    push(@new_numbers, $result);
                    $results{$result} = 1;
                }
            }
        }
    }

    return reduce { $a + $b } 0, keys %results;
}

1;