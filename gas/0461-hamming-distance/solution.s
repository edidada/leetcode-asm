# LeetCode 461. Hamming Distance
# int hammingDistance(int x, int y)

	.text
	.globl	hammingDistance
	.type	hammingDistance, @function
hammingDistance:
	movl	%edi, %eax
	xorl	%esi, %eax
	xorl	%ecx, %ecx
.L461l:
	testl	%eax, %eax
	jz	.L461d
	movl	%eax, %edx
	andl	$1, %edx
	addl	%edx, %ecx
	shrl	$1, %eax
	jmp	.L461l
.L461d:
	movl	%ecx, %eax
	ret
	.size	hammingDistance, .-hammingDistance