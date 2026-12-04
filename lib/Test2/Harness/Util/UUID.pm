package Test2::Harness::Util::UUID;
use strict;
use warnings;

our $VERSION = '1.000183';

use Test2::Util::UUID qw/gen_uuid/;
use Importer 'Importer' => 'import';

our @EXPORT    = qw/gen_uuid/;
our @EXPORT_OK = qw/UG gen_uuid/;

# Only for backward compatibility: the released Test2-Harness-UI calls UG() to make its ids. Nothing here uses it,
# and it will be removed, with the Data::UUID prerequisite, once the UI that no longer needs it is released.
my ($UG, $UG_PID);

sub UG {
    return $UG if $UG && $UG_PID && $UG_PID == $$;

    require Data::UUID;
    $UG_PID = $$;
    return $UG = Data::UUID->new;
}

1;

__END__

=pod

=encoding UTF-8

=head1 NAME

Test2::Harness::Util::UUID - Utils for generating UUIDs.

=head1 DESCRIPTION

This module provides a consistent UUID source for all of Test2::Harness.

=head1 SYNOPSIS

    use Test2::Harness::Util::UUID qw/gen_uuid/;

    my $uuid = gen_uuid();

=head1 EXPORTS

=over 4

=item $uuid = gen_uuid()

Returns a new upper case UUID string from L<Test2::Util::UUID>, a version 7
UUID unless the C<TEST2_UUID_BACKEND> environment variable picks another
backend.

=item $ug = UG()

Returns a L<Data::UUID> instance for the current process. It is exported only
on request, and C<gen_uuid()> does not use it.

It exists only for older releases of Test2-Harness-UI, and will be removed in
a future release.

=back

=head1 SOURCE

The source code repository for Test2-Harness can be found at
F<http://github.com/Test-More/Test2-Harness/>.

=head1 MAINTAINERS

=over 4

=item Chad Granum E<lt>exodist7@gmail.comE<gt>

=back

=head1 AUTHORS

=over 4

=item Chad Granum E<lt>exodist7@gmail.comE<gt>

=back

=head1 COPYRIGHT

Copyright 2020 Chad Granum E<lt>exodist7@gmail.comE<gt>.

This program is free software; you can redistribute it and/or
modify it under the same terms as Perl itself.

See F<http://dev.perl.org/licenses/>

=cut
