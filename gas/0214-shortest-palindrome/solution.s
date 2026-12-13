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
	leaq	t214(%rip), %r14
	xorl	%ecx, %ecx
.L214cp1:
	cmpl	%r13d, %ecx
	jge	.L214cp1d
	movslq	%ecx, %rax
	movb	(%r12,%rax), %dl
	movb	%dl, (%r14,%rax)
	incl	%ecx
	jmp	.L214cp1
.L214cp1d:
	movslq	%r13d, %rax
	movb	$35, (%r14,%rax)
	xorl	%ecx, %ecx
.L214cp2:
	cmpl	%r13d, %ecx
	jge	.L214cp2d
	movl	%r13d, %eax
	decl	%eax
	subl	%ecx, %eax
	cltq
	movb	(%r12,%rax), %dl
	movl	%r13d, %r8d
	incl	%r8d
	addl	%ecx, %r8d
	movslq	%r8d, %r8
	movb	%dl, (%r14,%r8)
	incl	%ecx
	jmp	.L214cp2
.L214cp2d:
	movl	%r13d, %eax
	addl	%r13d, %eax
	incl	%eax
	cltq
	movb	$0, (%r14,%rax)
	leaq	pi214(%rip), %r15
	movl	$0, (%r15)
	xorl	%ebx, %ebx
	movl	$1, %ecx
.L214kmp:
	movl	%r13d, %eax
	addl	%r13d, %eax
	cmpl	%eax, %ecx
	jg	.L214kmpd
.L214back:
	testl	%ebx, %ebx
	jz	.L214cmp
	movslq	%ecx, %rax
	movb	(%r14,%rax), %dl
	movslq	%ebx, %rax
	cmpb	(%r14,%rax), %dl
	je	.L214cmp
	leal	-1(%rbx), %eax
	cltq
	movl	(%r15,%rax,4), %ebx
	jmp	.L214back
.L214cmp:
	movslq	%ecx, %rax
	movb	(%r14,%rax), %dl
	movslq	%ebx, %rax
	cmpb	(%r14,%rax), %dl
	jne	.L214setpi
	incl	%ebx
.L214setpi:
	movslq	%ecx, %rax
	movl	%ebx, (%r15,%rax,4)
	incl	%ecx
	jmp	.L214kmp
.L214kmpd:
	movl	%r13d, %eax
	addl	%r13d, %eax
	subl	%ebx, %eax
	movl	%eax, %r15d
	movslq	%eax, %rdi
	incq	%rdi
	call	malloc@PLT
	movq	%rax, %r14
	movl	%r13d, %eax
	subl	%ebx, %eax
	xorl	%ecx, %ecx
.L214f1:
	cmpl	%eax, %ecx
	jge	.L214f1d
	movl	%r13d, %edx
	decl	%edx
	subl	%ecx, %edx
	movslq	%edx, %rdx
	movb	(%r12,%rdx), %dl
	movslq	%ecx, %r8
	movb	%dl, (%r14,%r8)
	incl	%ecx
	jmp	.L214f1
.L214f1d:
	movl	%eax, %r8d
	movl	%ebx, %ecx
.L214f2:
	cmpl	%r13d, %ecx
	jge	.L214f2d
	movslq	%ecx, %rdx
	movb	(%r12,%rdx), %dl
	movl	%ecx, %edx
	subl	%ebx, %edx
	addl	%r8d, %edx
	movslq	%edx, %rdx
	movb	%dl, (%r14,%rdx)
	incl	%ecx
	jmp	.L214f2
.L214f2d:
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
	.bss
t214:	.zero	200005
pi214:	.zero	800020