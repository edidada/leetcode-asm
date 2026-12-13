# LeetCode 403. Frog Jump
# bool canCross(int *stones, int stonesSize)

	.text
	.globl	canCross
	.type	canCross, @function
canCross:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	dp403(%rip), %r14

	cmpl	$1, %r13d
	jg	.L403chk
	movl	$1, %eax
	jmp	.L403ret
.L403chk:
	cmpl	$1, 4(%r12)
	je	.L403go
	xorl	%eax, %eax
	jmp	.L403ret
.L403go:
	movl	%r13d, %eax
	imull	%r13d, %eax
	incl	%eax
	xorl	%ecx, %ecx
.L403z:
	cmpl	%eax, %ecx
	jge	.L403zd
	movb	$0, (%r14,%rcx)
	incl	%ecx
	jmp	.L403z
.L403zd:
	movb	$1, (%r14)
	movl	$1, %ebx
.L403out:
	cmpl	%r13d, %ebx
	jge	.L403outd
	xorl	%ebp, %ebp
.L403in:
	cmpl	%ebx, %ebp
	jge	.L403ind
	movslq	%ebx, %rax
	movl	(%r12,%rax,4), %r8d
	movslq	%ebp, %rax
	subl	(%r12,%rax,4), %r8d
	cmpl	$0, %r8d
	jle	.L403inx
	cmpl	%r13d, %r8d
	jg	.L403inx
	movl	%ebp, %eax
	imull	%r13d, %eax
	addl	%r8d, %eax
	movslq	%eax, %rax
	cmpb	$0, (%r14,%rax)
	je	.L403inx
	movl	%ebx, %eax
	imull	%r13d, %eax
	movl	%eax, %r9d
	movl	%r8d, %r10d
	decl	%r10d
	js	.L403k1
	movl	%r9d, %eax
	addl	%r10d, %eax
	movslq	%eax, %rax
	movb	$1, (%r14,%rax)
.L403k1:
	movl	%r9d, %eax
	addl	%r8d, %eax
	movslq	%eax, %rax
	movb	$1, (%r14,%rax)
	movl	%r8d, %r10d
	incl	%r10d
	cmpl	%r13d, %r10d
	jg	.L403inx
	movl	%r9d, %eax
	addl	%r10d, %eax
	movslq	%eax, %rax
	movb	$1, (%r14,%rax)
.L403inx:
	incl	%ebp
	jmp	.L403in
.L403ind:
	incl	%ebx
	jmp	.L403out
.L403outd:
	movl	%r13d, %eax
	decl	%eax
	imull	%r13d, %eax
	movl	%eax, %r9d
	xorl	%ecx, %ecx
.L403ans:
	cmpl	%r13d, %ecx
	jg	.L403no
	movl	%r9d, %eax
	addl	%ecx, %eax
	movslq	%eax, %rax
	cmpb	$0, (%r14,%rax)
	jne	.L403yes
	incl	%ecx
	jmp	.L403ans
.L403yes:
	movl	$1, %eax
	jmp	.L403ret
.L403no:
	xorl	%eax, %eax
.L403ret:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	canCross, .-canCross

	.bss
	.align	1
dp403:
	.zero	4002005