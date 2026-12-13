	.text
	.globl	widthOfBinaryTree
	.type	widthOfBinaryTree, @function
widthOfBinaryTree:
	testq	%rdi, %rdi
	jz	.L662zero
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	leaq	qn662(%rip), %r10
	leaq	qi662(%rip), %r11
	movq	%rdi, (%r10)
	movq	$0, (%r11)
	xorl	%r12d, %r12d
	movl	$1, %r13d
	xorl	%r14d, %r14d
.L662lvl:
	cmpl	%r13d, %r12d
	jge	.L662done
	movslq	%r12d, %rax
	movq	(%r11,%rax,8), %rbp
	movslq	%r13d, %rcx
	decq	%rcx
	movq	(%r11,%rcx,8), %r9
	subq	%rbp, %r9
	incq	%r9
	cmpq	%r14, %r9
	jle	.L662nw
	movq	%r9, %r14
.L662nw:
	movl	%r13d, %r15d
	movl	%r12d, %ebx
.L662lev:
	cmpl	%r13d, %ebx
	jge	.L662levd
	movslq	%ebx, %rax
	movq	(%r10,%rax,8), %rdi
	movq	(%r11,%rax,8), %r8
	subq	%rbp, %r8
	addq	%r8, %r8
	movq	8(%rdi), %rax
	testq	%rax, %rax
	jz	.L662nl
	movslq	%r15d, %rcx
	movq	%rax, (%r10,%rcx,8)
	movq	%r8, (%r11,%rcx,8)
	incl	%r15d
.L662nl:
	movq	16(%rdi), %rax
	testq	%rax, %rax
	jz	.L662nr
	movslq	%r15d, %rcx
	movq	%rax, (%r10,%rcx,8)
	leaq	1(%r8), %r9
	movq	%r9, (%r11,%rcx,8)
	incl	%r15d
.L662nr:
	incl	%ebx
	jmp	.L662lev
.L662levd:
	movl	%r13d, %r12d
	movl	%r15d, %r13d
	jmp	.L662lvl
.L662done:
	movl	%r14d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
.L662zero:
	xorl	%eax, %eax
	ret
	.size	widthOfBinaryTree, .-widthOfBinaryTree
	.bss
	.align	32
qn662:
	.zero	32768
qi662:
	.zero	32768
	.section	.note.GNU-stack,"",@progbits
