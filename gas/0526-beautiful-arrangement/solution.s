# LeetCode 526. Beautiful Arrangement
# int countArrangement(int n)

	.text
dfs526:
	cmpl	n526(%rip), %edi
	jg	.L526full
	movl	$1, %ecx
.L526loop:
	cmpl	n526(%rip), %ecx
	jg	.L526back
	btl	%ecx, %esi
	jc	.L526nxt
	movl	%ecx, %eax
	xorl	%edx, %edx
	divl	%edi
	testl	%edx, %edx
	jz	.L526place
	movl	%edi, %eax
	xorl	%edx, %edx
	movl	%ecx, %r9d
	divl	%r9d
	testl	%edx, %edx
	jnz	.L526nxt
.L526place:
	movl	$1, %eax
	shll	%cl, %eax
	movl	%esi, %edx
	orl	%eax, %edx
	pushq	%rcx
	pushq	%rsi
	pushq	%rdi
	movl	%edx, %esi
	leal	1(%rdi), %eax
	movl	%eax, %edi
	call	dfs526
	popq	%rdi
	popq	%rsi
	popq	%rcx
.L526nxt:
	incl	%ecx
	jmp	.L526loop
.L526back:
	ret
.L526full:
	incl	cnt526(%rip)
	ret

	.globl	countArrangement
	.type	countArrangement, @function
countArrangement:
	pushq	%rbx
	movl	%edi, n526(%rip)
	movl	$0, cnt526(%rip)
	movl	$1, %edi
	xorl	%esi, %esi
	call	dfs526
	movl	cnt526(%rip), %eax
	popq	%rbx
	ret
	.size	countArrangement, .-countArrangement

	.bss
	.align	4
n526:
	.zero	4
cnt526:
	.zero	4