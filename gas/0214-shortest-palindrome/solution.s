# 214. Shortest Palindrome
	.text
	.globl	shortestPalindrome
	.type	shortestPalindrome, @function
shortestPalindrome:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	xorl	%r13d, %r13d
.L214len:
	cmpb	$0, (%r12,%r13)
	je	.L214lend
	incl	%r13d
	jmp	.L214len
.L214lend:
	movl	%r13d, %ebx
.L214try:
	cmpl	$1, %ebx
	jle	.L214found
	xorl	%ecx, %ecx
	movl	%ebx, %edx
	decl	%edx
.L214chk:
	cmpl	%edx, %ecx
	jge	.L214found
	movslq	%ecx, %rax
	movb	(%r12,%rax), %r8b
	movslq	%edx, %rax
	cmpb	(%r12,%rax), %r8b
	jne	.L214shrink
	incl	%ecx
	decl	%edx
	jmp	.L214chk
.L214shrink:
	decl	%ebx
	jmp	.L214try
.L214found:
	movl	%r13d, %r15d
	addl	%r13d, %r15d
	subl	%ebx, %r15d
	movslq	%r15d, %rdi
	incq	%rdi
	call	malloc@PLT
	movq	%rax, %r14
	movl	%r13d, %eax
	subl	%ebx, %eax
	xorl	%ecx, %ecx
.L214pre:
	cmpl	%eax, %ecx
	jge	.L214pred
	movl	%r13d, %edx
	decl	%edx
	subl	%ecx, %edx
	movslq	%edx, %rdx
	movb	(%r12,%rdx), %r8b
	movslq	%ecx, %r9
	movb	%r8b, (%r14,%r9)
	incl	%ecx
	jmp	.L214pre
.L214pred:
	movl	%eax, %r10d
	movl	%ebx, %ecx
.L214suf:
	cmpl	%r13d, %ecx
	jge	.L214sufd
	movl	%ecx, %edx
	subl	%ebx, %edx
	addl	%r10d, %edx
	movslq	%ecx, %rax
	movb	(%r12,%rax), %r8b
	movslq	%edx, %rdx
	movb	%r8b, (%r14,%rdx)
	incl	%ecx
	jmp	.L214suf
.L214sufd:
	movslq	%r15d, %rax
	movb	$0, (%r14,%rax)
	movq	%r14, %rax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	shortestPalindrome, .-shortestPalindrome