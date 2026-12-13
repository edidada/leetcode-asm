# LeetCode 416. Partition Equal Subset Sum
# bool canPartition(int *nums, int numsSize)

	.text
	.globl	canPartition
	.type	canPartition, @function
canPartition:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movq	%rdi, %r12
	movl	%esi, %r13d
	xorq	%rbp, %rbp
	xorl	%ecx, %ecx
.L416s:
	cmpl	%r13d, %ecx
	jge	.L416sd
	movslq	%ecx, %rax
	movslq	(%r12,%rax,4), %rdx
	addq	%rdx, %rbp
	incl	%ecx
	jmp	.L416s
.L416sd:
	testb	$1, %bpl
	jz	.L416even
	xorl	%eax, %eax
	jmp	.L416ret
.L416even:
	movq	%rbp, %r14
	shrq	$1, %r14
	leaq	dp416(%rip), %rbx
	movl	%r14d, %eax
	incl	%eax
	xorl	%ecx, %ecx
.L416z:
	cmpl	%eax, %ecx
	jge	.L416zd
	movb	$0, (%rbx,%rcx)
	incl	%ecx
	jmp	.L416z
.L416zd:
	movb	$1, (%rbx)
	xorl	%r15d, %r15d
.L416it:
	cmpl	%r13d, %r15d
	jge	.L416itd
	movslq	%r15d, %rax
	movslq	(%r12,%rax,4), %r8
	movq	%r14, %r9
.L416c:
	cmpq	%r8, %r9
	jl	.L416cd
	movq	%r9, %rax
	subq	%r8, %rax
	cmpb	$0, (%rbx,%rax)
	je	.L416cn
	movb	$1, (%rbx,%r9)
.L416cn:
	decq	%r9
	jmp	.L416c
.L416cd:
	incl	%r15d
	jmp	.L416it
.L416itd:
	movzbl	(%rbx,%r14), %eax
.L416ret:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	canPartition, .-canPartition

	.bss
	.align	1
dp416:
	.zero	10005