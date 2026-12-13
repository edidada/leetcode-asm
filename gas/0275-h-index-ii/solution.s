# LeetCode 275. H-Index II
# int hIndex(int *citations, int citationsSize)
# 二分第一个满足 citations[mid] >= n - mid 的位置，答案即 n - lo。

	.text
	.globl	hIndex
hIndex:
	xorl	%eax, %eax
	movl	%esi, %r8d
.L275_loop:
	cmpl	%r8d, %eax
	jge	.L275_done
	movl	%eax, %r9d
	addl	%r8d, %r9d
	shrl	$1, %r9d
	movl	%esi, %r10d
	subl	%r9d, %r10d
	movl	(%rdi,%r9,4), %r11d
	cmpl	%r10d, %r11d
	jge	.L275_left
	movl	%r9d, %eax
	incl	%eax
	jmp	.L275_loop
.L275_left:
	movl	%r9d, %r8d
	jmp	.L275_loop
.L275_done:
	movl	%esi, %eax
	subl	%r8d, %eax
	ret

	.section .note.GNU-stack,"",@progbits
