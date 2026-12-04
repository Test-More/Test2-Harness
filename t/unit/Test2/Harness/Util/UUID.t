use Test2::V0;

BEGIN { delete $ENV{TEST2_UUID_BACKEND} }

use Test2::Harness::Util::UUID qw/gen_uuid UG/;

my $V7 = qr/^[0-9A-F]{8}-[0-9A-F]{4}-7[0-9A-F]{3}-[89AB][0-9A-F]{3}-[0-9A-F]{12}$/;

like(gen_uuid(), $V7, "gen_uuid() returns a version 7 UUID") for 1 .. 10;

isa_ok(UG(), 'Data::UUID');
ref_is(UG(), UG(), "UG() reuses its instance within a process");

done_testing;
