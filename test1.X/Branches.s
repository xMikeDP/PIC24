; The following code will be placed in the executable
; code section.
.text
.global __reset
__reset:
LOOP:
mov 0x1020, w0 ;INW0=0001
xor w0, #0x12, w10 ;random xor for post route
add w0, w0, w0 ;w0=2 => Z = 0
bra z, ERROR ;should not jump to ERROR
sub w0, w0, w0 ;w0=0 => Z = 1
bra z, TEST_CARRY ;should jump to TEST_CARRY
bra ERROR ;fails to jump to TEST_CARRY
TEST_CARRY:
mov 0x1020, w0 ;INW0=0001
add w0, w0, w0 ;w0=2 => C = 0
bra c, ERROR ;should not jump to ERROR
mov 0x1020, w0 ;INW0=0001
mov 0x1022, w1 ;INW1=FFFF
add w0, w1, w0 ;carry => C = 1
bra c, TEST_OVERFLOW ;should jump to TEST_OVERFLOW
bra ERROR ;fails to jump to TEST_OVERFLOW
TEST_OVERFLOW:
mov 0x1020, w0 ;INW0=0001
add w0, w0, w0 ;w0=2 => OV = 0
bra ov, ERROR ;should not jump to ERROR
mov 0x1022, w1 ;INW1=7FFF
add w0, w1, w0 ;w0=1 and OV => OV = 1
bra ov, TEST_NEGATIVE ;should jump to TEST_NEGATIVE
bra ERROR ;fails to jump to TEST_OVERFLOW
TEST_NEGATIVE:
add w0, w0, w0 ;w0=2 => N = 0
bra n, ERROR ;should not jump to ERROR
mov 0x1020, w1 ;INW0=0001
sub w1, w0, w0 ;1-2 = -1 => N = 1
bra n, LOOP ;should jump to LOOP
bra ERROR ;fails to jump to LOOP
ERROR:
mov 0x1024, w0 ;send anything to OUTW0
.end