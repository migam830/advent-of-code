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
my $max = 0;
my $maxid;
for (my $i = 0; $i < 3; $i++) {
	while (my($key, $value) = each(%freq)) {
		if ($value > $max) {
			$max = $value;
			$maxid = $key;
		}
	}
	$maxthree[$i] = $maxid;
	$freq{$maxid} = 0;
	$max = 0;
	$maxid = undef;
}

my $finalanswer = $maxthree[0] * $maxthree[1] * $maxthree[2];
print "Final answer: $finalanswer\n";
