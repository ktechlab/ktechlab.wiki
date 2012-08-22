#!/usr/bin/perl -w

use strict;
use Parse::MediaWikiDump;

my $file = shift(@ARGV) or die "must specify a Mediawiki dump file";
my $pages = Parse::MediaWikiDump::Pages->new($file);
my $page;


while(defined($page = $pages->next)) {
    print $page->title, "\n" ;
    my $name = $page->title ;
    my $contents_ref = $page->text;
	my $contents = $$contents_ref ;

#	print $contents, "\n" ;
#	print $page->text, "\n" ;

#	print "$contents" ;

    my $pagedump ;

    open($pagedump, ">$name.mediawiki");
    print $pagedump "$contents" ;
    close($pagedump);

}
