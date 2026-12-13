# 378. Kth Smallest Element in a Sorted Matrix
	.text
	.globl	kthSmallest
	.type	kthSmallest, @function
kthSmallest:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	%ecx, %r14d
	movq	%rdx, %r15
	movq	(%r12), %rax
	movl	(%rax), %ebx
	movl	%r13d, %eax
	decl	%eax
	cltq
	movq	(%r12,%rax,8), %rax
	movl	%r13d, %ecx
	decl	%ecx
	movslq	%ecx, %rcx
	movl	(%rax,%rcx,4), %r11d
.L378loop:
	cmpl	%r11d, %ebx
	jge	.L378done
	movl	%ebx, %edx
	movl	%r11d, %eax
	subl	%edx, %eax
	sarl	$1, %eax
	addl	%edx, %eax
	movl	%eax, %r8d
	xorl	%r9d, %r9d
	xorl	%r10d, %r10d
.L378row:
	cmpl	%r13d, %r10d
	jge	.L378rowdone
	movslq	%r10d, %rax
	movq	(%r12,%rax,8), %rsi
	movslq	%r13d, %rdx
	xorl	%ecx, %ecx
	movq	%rdx, %rdi
.L378bin:
	cmpq	%rdi, %rcx
	jge	.L378binend
	leaq	(%rcx,%rdi), %rax
	shrq	$1, %rax
	movl	(%rsi,%rax,4), %edx
	cmpl	%r8d, %edx
	jg	.L378hi
	leaq	1(%rax), %rcx
	jmp	.L378bin
.L378hi:
	movq	%rax, %rdi
	jmp	.L378bin
.L378binend:
	addl	%ecx, %r9d
	incl	%r10d
	jmp	.L378row
.L378rowdone:
	cmpl	%r14d, %r9d
	jl	.L378low
	movl	%r8d, %r11d
	jmp	.L378loop
.L378low:
	leal	1(%r8), %ebx
	jmp	.L378loop
.L378done:
	movl	%ebx, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	kthSmallest, .-kthSmallest