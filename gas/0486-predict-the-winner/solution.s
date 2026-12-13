# LeetCode 486. Predict the Winner
# bool predictTheWinner(int *nums, int numsSize)

	.text
	.globl	predictTheWinner
	.type	predictTheWinner, @function
predictTheWinner:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp

	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	dp486(%rip), %r14

	xorl	%ecx, %ecx
.L486diag:
	cmpl	%r13d, %ecx
	jge	.L486diagd
	movslq	%ecx, %rax
	movl	(%r12,%rax,4), %edx
	imull	$21, %ecx, %eax
	addl	%ecx, %eax
	movslq	%eax, %rax
	movl	%edx, (%r14,%rax,4)
	incl	%ecx
	jmp	.L486diag
.L486diagd:
	movl	$2, %r15d
.L486len:
	cmpl	%r13d, %r15d
	jg	.L486ret
	xorl	%ebx, %ebx
.L486i:
	movl	%ebx, %eax
	addl	%r15d, %eax
	decl	%eax
	cmpl	%r13d, %eax
	jge	.L486lenext
	movslq	%ebx, %rcx
	movl	(%r12,%rcx,4), %edx
	movl	%ebx, %ecx
	incl	%ecx
	imull	$21, %ecx, %ecx
	addl	%eax, %ecx
	movslq	%ecx, %rcx
	subl	(%r14,%rcx,4), %edx
	movl	%eax, %ecx
	movslq	%ecx, %rcx
	movl	(%r12,%rcx,4), %r8d
	movl	%ebx, %ecx
	imull	$21, %ecx, %ecx
	addl	%eax, %ecx
	decl	%ecx
	movslq	%ecx, %rcx
	subl	(%r14,%rcx,4), %r8d
	cmpl	%edx, %r8d
	jle	.L486keep
	movl	%r8d, %edx
.L486keep:
	movl	%ebx, %ecx
	imull	$21, %ecx, %ecx
	addl	%eax, %ecx
	movslq	%ecx, %rcx
	movl	%edx, (%r14,%rcx,4)
	incl	%ebx
	jmp	.L486i
.L486lenext:
	incl	%r15d
	jmp	.L486len
.L486ret:
	movl	%r13d, %eax
	decl	%eax
	movslq	%eax, %rax
	movl	(%r14,%rax,4), %eax
	testl	%eax, %eax
	setns	%al
	movzbl	%al, %eax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	predictTheWinner, .-predictTheWinner

	.bss
	.align	4
dp486:
	.zero	1764