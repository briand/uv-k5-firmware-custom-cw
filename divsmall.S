	.syntax unified
	.cpu cortex-m0
	.thumb
	.section .text.divsmall,"ax",%progbits
	.global __aeabi_uidiv
	.global __aeabi_uidivmod
	.global __udivsi3
	.global __aeabi_idiv
	.global __aeabi_idivmod
	.global __divsi3
@ unsigned: r0/r1 -> q in r0, r in r1. Clobbers r2, r3 (AAPCS-allowed). x/0 -> 0xFFFFFFFF
	.thumb_func
__aeabi_uidiv:
	.thumb_func
__aeabi_uidivmod:
	.thumb_func
__udivsi3:
	push {r4, lr}
	movs r2, #0          @ remainder
	movs r3, #32
1:	adds r0, r0, r0      @ shift dividend msb -> carry
	adcs r2, r2
	bcs  2f              @ 33-bit remainder is always >= divisor
	cmp  r2, r1
	blo  3f
2:	subs r2, r2, r1
	adds r0, #1
3:	subs r3, #1
	bne  1b
	mov  r1, r2
	pop  {r4, pc}
@ signed: truncates toward zero, remainder takes the dividend's sign
	.thumb_func
__aeabi_idiv:
	.thumb_func
__aeabi_idivmod:
	.thumb_func
__divsi3:
	push {r4, r5, r6, lr}
	movs r4, r0
	movs r5, r0
	eors r5, r1
	cmp  r0, #0
	bge  1f
	rsbs r0, r0, #0
1:	cmp  r1, #0
	bge  2f
	rsbs r1, r1, #0
2:	bl   __udivsi3
	cmp  r5, #0
	bge  3f
	rsbs r0, r0, #0
3:	cmp  r4, #0
	bge  4f
	rsbs r1, r1, #0
4:	pop  {r4, r5, r6, pc}
