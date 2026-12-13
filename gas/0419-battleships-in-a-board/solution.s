# LeetCode 419. Battleships in a Board
# int countBattleships(char **board, int boardSize, int *boardColSize)

	.text
	.globl	countBattleships
	.type	countBattleships, @function
countBattleships:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	(%rdx), %r14d

	xorl	%r15d, %r15d
	xorl	%ebx, %ebx
.L419row:
	cmpl	%r13d, %ebx
	jge	.L419done
	xorl	%ebp, %ebp
.L419col:
	cmpl	%r14d, %ebp
	jge	.L419cd
	movq	(%r12,%rbx,8), %rax
	cmpb	$88, (%rax,%rbp)
	jne	.L419nx
	testl	%ebx, %ebx
	jz	.L419left
	movq	-8(%r12,%rbx,8), %rdx
	cmpb	$88, (%rdx,%rbp)
	je	.L419nx
.L419left:
	testl	%ebp, %ebp
	jz	.L419cnt
	movq	(%r12,%rbx,8), %rdx
	cmpb	$88, -1(%rdx,%rbp)
	je	.L419nx
.L419cnt:
	incl	%r15d
.L419nx:
	incl	%ebp
	jmp	.L419col
.L419cd:
	incl	%ebx
	jmp	.L419row
.L419done:
	movl	%r15d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	countBattleships, .-countBattleships