	.text
	.globl	minDistance583
	.type	minDistance583, @function
minDistance583:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movq	%rsi, %r13
	xorl	%r14d, %r14d
.L583len1:
	cmpb	$0, (%r12,%r14)
	je	.L583len1d
	incl	%r14d
	jmp	.L583len1
.L583len1d:
	xorl	%r15d, %r15d
.L583len2:
	cmpb	$0, (%r13,%r15)
	je	.L583len2d
	incl	%r15d
	jmp	.L583len2
.L583len2d:
	leaq	prev583(%rip), %r8
	leaq	cur583(%rip), %r9
	xorl	%ecx, %ecx
.L583zero:
	cmpl	%r15d, %ecx
	jg	.L583zerod
	movl	$0, (%r8,%rcx,4)
	incl	%ecx
	jmp	.L583zero
.L583zerod:
	xorl	%ebx, %ebx
.L583row:
	cmpl	%r14d, %ebx
	jge	.L583done
	movl	$0, (%r9)
	movl	$1, %ebp
.L583col:
	cmpl	%r15d, %ebp
	jg	.L583cold
	movslq	%ebx, %rax
	movzbl	-1(%r12,%rax), %ecx
	movslq	%ebp, %rax
	movzbl	-1(%r13,%rax), %edx
	cmpl	%edx, %ecx
	jne	.L583diff
	movslq	%ebp, %rax
	movl	-4(%r8,%rax,4), %ecx
	incl	%ecx
	jmp	.L583store
.L583diff:
	movslq	%ebp, %rax
	movl	(%r8,%rax,4), %ecx
	movl	-4(%r9,%rax,4), %edx
	cmpl	%ecx, %edx
	jle	.L583store
	movl	%edx, %ecx
.L583store:
	movslq	%ebp, %rax
	movl	%ecx, (%r9,%rax,4)
	incl	%ebp
	jmp	.L583col
.L583cold:
	movq	%r8, %rax
	movq	%r9, %r8
	movq	%rax, %r9
	incl	%ebx
	jmp	.L583row
.L583done:
	movslq	%r15d, %rax
	movl	(%r8,%rax,4), %eax
	movl	%r14d, %ecx
	addl	%r15d, %ecx
	subl	%eax, %ecx
	subl	%eax, %ecx
	movl	%ecx, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	minDistance583, .-minDistance583
	.bss
	.align	32
prev583:
	.zero	4020
cur583:
	.zero	4020
	.section	.note.GNU-stack,"",@progbits
