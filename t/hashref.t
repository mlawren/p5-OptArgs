#!perl
use strict;
use warnings;
use Test2::V0;
use OptArgs2;

@ARGV = ();    # just in case this script got called with some

my ( $e, $class, $opts, $file );

cmd 'c1' => (
    comment => 'the base command',
    optargs => [
        kv => {
            isa     => 'HashRef',
            comment => 'key=val arg',
        },
        kvg => {
            isa     => 'HashRef',
            comment => 'key=val arg greedy',
            greedy  => 1,
        },
        opt => {
            isa     => '--HashRef',
            alias   => 'o',
            comment => 'key=val opt',
        },
    ],
);

( $class, $opts, $file ) = class_optargs( 'c1', 'k=v' );
is( $opts, { kv => { k => 'v' }, }, 'arg HashRef' );

( $class, $opts, $file ) = class_optargs( 'c1', 'k=v', 'k2=v2' );
is(
    $opts,
    {
        kv  => { k  => 'v', },
        kvg => { k2 => 'v2', },
    },
    'arg HashRef greedy 1'
);

( $class, $opts, $file ) = class_optargs( 'c1', 'k=v', 'k2=v2', 'k3=v3,v4', );
is(
    $opts,
    {
        kv  => { k => 'v', },
        kvg => {
            k2 => 'v2',
            k3 => 'v3,v4',
        },
    },
    'arg HashRef greedy comma'
);

( $class, $opts, $file ) = class_optargs( 'c1', 'k=v', '-o' => 'a=b,c', );
is( $opts, { kv => { k => 'v' }, opt => { a => 'b,c' } }, 'opt HashRef' );

cmd 'c2' => (
    comment => 'the base command',
    optargs => [
        i => {
            isa     => 'Int',
            comment => 'int arg',
        },
    ],
);

todo 'not implemented yet' => sub {
    $e = dies { class_optargs( 'c2', 'not_a_number' ) };
    like( $e, qr{ not a number }, 'arg type check' );
};

done_testing;
