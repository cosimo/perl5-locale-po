=head1 NAME

t/comment-indentation.t

=head1 DESCRIPTION

Tests that translator comments keep the spaces after their first one, so
that indented comment lines survive loading and saving a file.

=cut

use strict;
use warnings;

use Test::More tests => 3;
use Locale::PO;
use File::Temp qw/tempfile/;
use File::Compare;

my $file = "t/comment-indentation.po";
my $aref = Locale::PO->load_file_asarray($file);
ok( $aref, "loaded ${file} file" );

TODO: {
    local $TODO = "the loader drops every space after a comment's first one";

    is( $aref->[1]->comment,
        "A translator comment whose second line is indented,\n"
          . "  because it continues the first one.\n" . "\n"
          . "    An indented paragraph after an empty comment line.",
        "comment keeps its indentation"
    );

    my ( $tempfh, $tempfile ) = tempfile;
    Locale::PO->save_file_fromarray( $tempfile, $aref );
    close $tempfh;

    ok( compare( $file, $tempfile ) == 0, "saved file is identical" );
}
