; The following code will be placed in the executable
; code section.
.text
.global __reset
__reset:
LOOP:
mov 0x1020, w0 ;INW0=0080
se w0, w1 ; w1 = ff80 (SE TEST)
lsr w1, #0x4, w2 ; w2 = ff80 >> 4 = 0ff8 (LSR TEST)
xor w2, #0x1f, w3 ; w3 = 0ff8 xor 001f = 0fe7 (XOR TEST)
rrnc w3, w4 ; w4 = 87f3 (RRNC TEST)
sub w0, w0, w5 ; w5 = 0 (Z = 1)
bra z, TEST_CARRY ; Z = 1 => jump to TEST_CARRY
bra LOOP
TEST_CARRY:
mov 0x1020, w0 ;INW0=ffff
mov 0x1022, w1 ;INW1=0001
add w0, w1, w2 ; w5 = 0000 (C = 1; Z = 1)
bra c, TEST_OVERFLOW ; C = 1 => jump to TEST_OVERFLOW
bra LOOP
TEST_OVERFLOW:
mov 0x1020, w0 ;INW0=7fff
mov 0x1022, w1 ;INW1=0001
add w0, w1, w2 ; w5 = 8000 (OV = 1; N = 1)
bra ov, TEST_NEGATIVE ; OV = 1 => jump to TEST_NEGATIVE
bra LOOP 
TEST_NEGATIVE:
bra n, CHECK ; N = 1 => jump to CHECK
bra LOOP   
CHECK:
mov 0x1020, w0 ;INW0=1234
mov 0x1022, w1 ;INW1=4321
add w0, w1, w2 ; random operation for check
bra LOOP
.end


