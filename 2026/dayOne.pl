#!/usr/bin/env perl

use warnings;
use strict;

open(my $file1, "ids.txt") or die "Can't open file";
my @ids;
while (<$file1>) {
	chomp($_);
	push (@ids, $_);
}
close($file1);

my %freq;
foreach my $id (@ids) {
	$freq{$id}++;
}

my @maxthree;
my @minthree;
my $max = 0;
my $maxid;
my $min = 0;
my $minid;
for (my $i = 0; $i < 3; $i++) {
	while (my($key, $value) = each(%freq)) {
		if ($min == 0) {
			$min = $value;
		}
		if ($value > $max) {
			$max = $value;
			$maxid = $key;
		}
		if ($value < $min) {
			$min = $value;
			$minid = $key;
		}
	}
	$maxthree[$i] = $maxid;
	$minthree[$i] = $minid;
	delete($freq{$maxid});
	delete($freq{$minid});
	$max = 0;
	$min = 0;
}

my $maxans = $maxthree[0] * $maxthree[1] * $maxthree[2];
my $minans = $minthree[0] * $minthree[1] * $minthree[2];
print "Maximum: $maxans, Minimum: $minans\n";
