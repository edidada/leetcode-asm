# LeetCode 1758. Minimum Changes To Make Alternating Binary String
# int minOperations(char *s)
# 统计与 "0101..." 不符的位数 c，答案 min(c, n-c)。

	.text
	.globl	minOperations
minOperations:
	xorl	%ecx, %ecx
	xorl	%eax, %eax
.L1758_loop:
	movzbl	(%rdi,%rcx), %edx
	testb	%dl, %dl
	jz	.L1758_done
	movl	%ecx, %esi
	andl	$1, %esi
	addl	$48, %esi
	cmpl	%esi, %edx
	je	.L1758_next
	incl	%eax
.L1758_next:
	incl	%ecx
	jmp	.L1758_loop
.L1758_done:
	movl	%ecx, %edx
	subl	%eax, %edx
	cmpl	%edx, %eax
	jle	.L1758_out
	movl	%edx, %eax
.L1758_out:
	ret

	.section .note.GNU-stack,"",@progbits