# LeetCode 440. K-th Smallest in Lexicographical Order
# int findKthNumber(int n, int k)
# 按字典树前缀计数：够了就下探，不够就右移。

	.text
	.globl	findKthNumber
findKthNumber:
	movl	%edi, %edi
	movl	%esi, %esi
	movq	$1, %r8
	decq	%rsi
.L440_loop:
	testq	%rsi, %rsi
	jle	.L440_done
	xorq	%r9, %r9
	movq	%r8, %r10
	movq	%r8, %r11
.L440_cnt:
	cmpq	%rdi, %r10
	jg	.L440_cnt_done
	movq	%r11, %rax
	cmpq	%rdi, %rax
	jle	.L440_nomin
	movq	%rdi, %rax
.L440_nomin:
	subq	%r10, %rax
	incq	%rax
	addq	%rax, %r9
	imulq	$10, %r10, %r10
	imulq	$10, %r11, %r11
	addq	$9, %r11
	jmp	.L440_cnt
.L440_cnt_done:
	cmpq	%rsi, %r9
	jg	.L440_descend
	incq	%r8
	subq	%r9, %rsi
	jmp	.L440_loop
.L440_descend:
	imulq	$10, %r8, %r8
	decq	%rsi
	jmp	.L440_loop
.L440_done:
	movq	%r8, %rax
	ret

	.section .note.GNU-stack,"",@progbits
