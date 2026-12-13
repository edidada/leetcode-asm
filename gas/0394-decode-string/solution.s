	.text
	.globl	decodeString
	.type	decodeString, @function
decodeString:
	movq	%rdi, sptr394(%rip)
	movl	$0, pos394(%rip)
	movl	$0, olen394(%rip)
	call	dec394
	movl	olen394(%rip), %ecx
	leaq	out394(%rip), %rdx
	movb	$0, (%rdx,%rcx)
	movq	%rdx, %rax
	ret
	.size	decodeString, .-decodeString

dec394:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
.L394loop:
	movl	pos394(%rip), %ecx
	movq	sptr394(%rip), %rsi
	movzbl	(%rsi,%rcx), %eax
	testb	%al, %al
	je	.L394ret
	cmpb	$93, %al
	je	.L394ret
	cmpb	$48, %al
	jb	.L394literal
	cmpb	$57, %al
	ja	.L394literal
	xorl	%r12d, %r12d
.L394dig:
	movzbl	(%rsi,%rcx), %eax
	cmpb	$48, %al
	jb	.L394digdone
	cmpb	$57, %al
	ja	.L394digdone
	imull	$10, %r12d, %r12d
	movzbl	%al, %eax
	subl	$48, %eax
	addl	%eax, %r12d
	incl	%ecx
	jmp	.L394dig
.L394digdone:
	incl	%ecx
	movl	%ecx, pos394(%rip)
	movl	olen394(%rip), %r13d
	call	dec394
	movl	pos394(%rip), %ecx
	movq	sptr394(%rip), %rsi
	cmpb	$93, (%rsi,%rcx)
	jne	.L394nobr
	incl	%ecx
	movl	%ecx, pos394(%rip)
.L394nobr:
	movl	olen394(%rip), %r14d
	subl	%r13d, %r14d
	decl	%r12d
.L394rep:
	testl	%r12d, %r12d
	jle	.L394loop
	xorl	%ebx, %ebx
.L394cpy:
	cmpl	%r14d, %ebx
	jge	.L394cpyd
	movq	%r13, %rax
	addq	%rbx, %rax
	leaq	out394(%rip), %rdi
	movzbl	(%rdi,%rax), %edx
	movl	olen394(%rip), %ecx
	movb	%dl, (%rdi,%rcx)
	incl	olen394(%rip)
	incl	%ebx
	jmp	.L394cpy
.L394cpyd:
	decl	%r12d
	jmp	.L394rep
.L394literal:
	movl	olen394(%rip), %edx
	leaq	out394(%rip), %rdi
	movb	%al, (%rdi,%rdx)
	incl	%edx
	movl	%edx, olen394(%rip)
	incl	%ecx
	movl	%ecx, pos394(%rip)
	jmp	.L394loop
.L394ret:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.bss
	.align	8
sptr394:
	.zero	8
pos394:
	.zero	4
olen394:
	.zero	4
out394:
	.zero	100002
	.section	.note.GNU-stack,"",@progbits