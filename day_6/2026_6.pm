package Day6;
use strict;
use warnings;

sub run {
    open(my $input,  "<",  "day_6/input.txt")  or die "Can't open input.txt: $!";
    
    my @lines = map { $_ =~ s/^\s+|\s+$//gr } <$input>;
    my $instruction_manual = read_instruction_manual(\@lines);
    
    print '* Part 1: ', part1($instruction_manual), "\n";
    print '* Part 2: ', part2($instruction_manual, { 1 => [20, 11], 2 => [22, 10], 3 => [20, 12] }, 7), "\n";
    # print '* Part 2: ', part2($instruction_manual, { 1 => [30, 47], 2 => [59, 29], 3 => [35, 56] }, 2026), "\n";
}

sub read_instruction_manual {
    my ($lines) = @_;
    
    my %instruction_manual = ();

    for (@$lines) {
        if ($_ =~ /^(\d+)-(.+)$/) {
            my $node = int $1;
            for my $adj (split(',', $2)) {
                $adj = int $adj;
                $instruction_manual{$node} = {} if not exists $instruction_manual{$node};
                $instruction_manual{$node}->{$adj} = 1;
                $instruction_manual{$adj}->{$node} = 1;
            }
        }
    }

    return \%instruction_manual;
}

sub part1 {
    my ($instruction_manual) = @_;
    my $n = int sqrt scalar(keys %$instruction_manual);

    my @corner_lights = grep { scalar(keys %{$instruction_manual->{$_}}) == 2 } keys %$instruction_manual;
    my $A_distances = get_distances($instruction_manual, $corner_lights[0]);

    my $B = 0;
    for (@corner_lights) {
        if ($A_distances->{$_} == $n - 1) {
            $B = $_;
            last;
        }
    }
    my $B_distances = get_distances($instruction_manual, $B);

    my $center_light = 0;
    for (keys %$instruction_manual) {
        if ($A_distances->{$_} == $n - 1 and $B_distances->{$_} == $n - 1) {
            $center_light = $_;
            last;
        }
    }

    return $center_light;
}

sub part2 {
    my ($instruction_manual, $ref_lights, $target_light) = @_;
    my $n = int sqrt scalar(keys %$instruction_manual);

    my @corner_lights = grep { scalar(keys %{$instruction_manual->{$_}}) == 2 } keys %$instruction_manual;
    my $A_distances = get_distances($instruction_manual, $corner_lights[0]);

    my $B = 0;
    for (@corner_lights) {
        if ($A_distances->{$_} == $n - 1) {
            $B = $_;
            last;
        }
    }
    my $B_distances = get_distances($instruction_manual, $B);

    my $y  = sub { my ($v) = @_; int(($A_distances->{$v} + $B_distances->{$v} - $n + 1) / 2) };
    my $x  = sub { my ($v) = @_; $A_distances->{$v} - $y->($v) };
    my $x_ = sub { my ($v) = @_; $n - 1 - $x->($v) };
    my $y_ = sub { my ($v) = @_; $n - 1 - $y->($v) };
    my @axes = ($x, $y, $x_, $y_);

    ROTATIONS: for (1..2) {
        for (1..4) {
            push(@axes, shift(@axes)); # rotate axes
            
            if (
                    check_order($ref_lights, 0, $axes[0])
                and check_order($ref_lights, 1, $axes[1])
            ) {
                last ROTATIONS;
            }
        }
        ($axes[0], $axes[2]) = ($axes[2], $axes[0]); # flip horizontally
    }

    my $ref_light = (keys %$ref_lights)[0];
    my $x_target = $axes[0]->($target_light) + $ref_lights->{$ref_light}->[0] - $axes[0]->($ref_light);
    my $y_target = $axes[1]->($target_light) + $ref_lights->{$ref_light}->[1] - $axes[1]->($ref_light);

    return "$y_target,$x_target";
}

sub get_distances {
    my ($graph, $start_node) = @_;

    # BFS
    my %distances = ($start_node => 0);
    my @nodes = ($start_node);

    while (@nodes) {
        my $node = shift(@nodes);

        for (keys %{$graph->{$node}}) {
            if (not exists $distances{$_}) {
                $distances{$_} = $distances{$node} + 1;
                push(@nodes, $_);
            }
        }
    }

    return \%distances;
}

sub check_order {
    my ($ref_points, $axis, $axis_fn) = @_;

    my ($a, $b, $c) = keys %$ref_points;
    return ($ref_points->{$a}->[$axis] <= $ref_points->{$b}->[$axis] == $axis_fn->($a) <= $axis_fn->($b)
        and $ref_points->{$a}->[$axis] <= $ref_points->{$c}->[$axis] == $axis_fn->($a) <= $axis_fn->($c)
        and $ref_points->{$b}->[$axis] <= $ref_points->{$c}->[$axis] == $axis_fn->($b) <= $axis_fn->($c));
}

1;