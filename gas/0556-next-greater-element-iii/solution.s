	.text
	.globl	nextGreaterElement3
	.type	nextGreaterElement3, @function
nextGreaterElement3:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	movslq	%edi, %r12
	leaq	d556(%rip), %r13
	xorl	%r14d, %r14d
	movl	%r12d, %eax
	movl	$10, %ecx
.L556dig:
	xorl	%edx, %edx
	divl	%ecx
	addl	$48, %edx
	movb	%dl, (%r13,%r14)
	incl	%r14d
	testl	%eax, %eax
	jne	.L556dig
	xorl	%ebx, %ebx
	movl	%r14d, %ecx
	decl	%ecx
.L556rev:
	cmpl	%ecx, %ebx
	jge	.L556revd
	movslq	%ebx, %rax
	movzbl	(%r13,%rax), %r8d
	movslq	%ecx, %rdx
	movzbl	(%r13,%rdx), %r9d
	movb	%r9b, (%r13,%rax)
	movb	%r8b, (%r13,%rdx)
	incl	%ebx
	decl	%ecx
	jmp	.L556rev
.L556revd:
	leal	-2(%r14), %ecx
.L556pivot:
	testl	%ecx, %ecx
	js	.L556none
	movslq	%ecx, %rax
	movzbl	(%r13,%rax), %ebx
	movzbl	1(%r13,%rax), %edx
	cmpl	%edx, %ebx
	jl	.L556found
	decl	%ecx
	jmp	.L556pivot
.L556found:
	movl	%ecx, %ebp
	leal	-1(%r14), %ecx
.L556findj:
	movslq	%ecx, %rax
	movzbl	(%r13,%rax), %edx
	movslq	%ebp, %r8
	movzbl	(%r13,%r8), %ebx
	cmpl	%ebx, %edx
	jg	.L556swap
	decl	%ecx
	jmp	.L556findj
.L556swap:
	movslq	%ebp, %r8
	movb	(%r13,%r8), %r9b
	movb	%dl, (%r13,%r8)
	movslq	%ecx, %rax
	movb	%r9b, (%r13,%rax)
	leal	1(%rbp), %ebx
	leal	-1(%r14), %ecx
.L556rev2:
	cmpl	%ecx, %ebx
	jge	.L556build
	movslq	%ebx, %rax
	movslq	%ecx, %r8
	movzbl	(%r13,%rax), %r9d
	movzbl	(%r13,%r8), %r10d
	movb	%r10b, (%r13,%rax)
	movb	%r9b, (%r13,%r8)
	incl	%ebx
	decl	%ecx
	jmp	.L556rev2
.L556build:
	xorq	%rax, %rax
	xorl	%ebx, %ebx
.L556b:
	cmpl	%r14d, %ebx
	jge	.L556bd
	movslq	%ebx, %rcx
	imulq	$10, %rax, %rax
	movzbl	(%r13,%rcx), %edx
	subl	$48, %edx
	addq	%rdx, %rax
	incl	%ebx
	jmp	.L556b
.L556bd:
	cmpq	$2147483647, %rax
	jg	.L556none
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
.L556none:
	movl	$-1, %eax
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	nextGreaterElement3, .-nextGreaterElement3
	.bss
	.align	8
d556:
	.zero	32
	.section	.note.GNU-stack,"",@progbits
