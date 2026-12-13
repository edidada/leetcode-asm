# LeetCode 475. Heaters
# int findRadius(int *houses, int housesSize, int *heaters, int heatersSize)

	.text
cmp475:
	movl	(%rdi), %eax
	subl	(%rsi), %eax
	ret

	.globl	findRadius
	.type	findRadius, @function
findRadius:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp

	movq	%rdi, %r12
	movl	%esi, %r13d
	movq	%rdx, %r14
	movl	%ecx, %r15d

	movq	%r14, %rdi
	movslq	%r15d, %rsi
	movl	$4, %edx
	leaq	cmp475(%rip), %rcx
	call	qsort@PLT

	xorl	%ebp, %ebp
	xorl	%ebx, %ebx
.L475h:
	cmpl	%r13d, %ebx
	jge	.L475done
	movslq	(%r12,%rbx,4), %r8
	xorl	%ecx, %ecx
	movl	%r15d, %edx
.L475bs:
	cmpl	%edx, %ecx
	jge	.L475bsd
	movl	%ecx, %eax
	addl	%edx, %eax
	shrl	$1, %eax
	movslq	%eax, %rax
	movslq	(%r14,%rax,4), %r9
	cmpq	%r8, %r9
	jge	.L475gl
	leal	1(%rax), %ecx
	jmp	.L475bs
.L475gl:
	movl	%eax, %edx
	jmp	.L475bs
.L475bsd:
	movq	$0x7fffffffffffffff, %r10
	cmpl	%r15d, %ecx
	jge	.L475left
	movslq	%ecx, %rax
	movslq	(%r14,%rax,4), %r9
	subq	%r8, %r9
	cmpq	%r10, %r9
	jge	.L475left
	movq	%r9, %r10
.L475left:
	testl	%ecx, %ecx
	jz	.L475cmp
	movslq	%ecx, %rax
	movslq	-4(%r14,%rax,4), %r9
	movq	%r8, %rax
	subq	%r9, %rax
	cmpq	%r10, %rax
	jge	.L475cmp
	movq	%rax, %r10
.L475cmp:
	cmpl	%ebp, %r10d
	jle	.L475hn
	movl	%r10d, %ebp
.L475hn:
	incl	%ebx
	jmp	.L475h
.L475done:
	movl	%ebp, %eax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findRadius, .-findRadius