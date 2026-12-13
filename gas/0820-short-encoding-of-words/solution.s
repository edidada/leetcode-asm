	.text
	.globl	minimumLengthEncoding
	.type	minimumLengthEncoding, @function
minimumLengthEncoding:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp
	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	ln820(%rip), %r14
	xorl	%ecx, %ecx
.Llc:
	cmpl	%r13d, %ecx
	jge	.Llcd
	movslq	%ecx, %rax
	movq	(%r12,%rax,8), %rdx
	xorl	%esi, %esi
.Lls:
	cmpb	$0, (%rdx,%rsi)
	je	.Llsd
	incl	%esi
	jmp	.Lls
.Llsd:
	movl	%esi, (%r14,%rax,4)
	incl	%ecx
	jmp	.Llc
.Llcd:
	xorl	%r8d, %r8d
	xorl	%ebx, %ebx
.Lwi:
	cmpl	%r13d, %ebx
	jge	.Lwid
	movslq	%ebx, %rax
	movl	(%r14,%rax,4), %r15d
	xorl	%ebp, %ebp
.Lwj:
	cmpl	%r13d, %ebp
	jge	.Lwjd
	cmpl	%ebx, %ebp
	je	.Lwjn
	movslq	%ebp, %rax
	movl	(%r14,%rax,4), %r9d
	cmpl	%r15d, %r9d
	jle	.Lwjn
	# suffix compare word[j] + (lenj-leni) vs word[i]
	movq	(%r12,%rax,8), %rdx
	movl	%r9d, %eax
	subl	%r15d, %eax
	cltq
	addq	%rax, %rdx
	movslq	%ebx, %rax
	movq	(%r12,%rax,8), %rsi
	xorl	%ecx, %ecx
.Lcmp:
	cmpl	%r15d, %ecx
	jge	.Lmatch
	movslq	%ecx, %rax
	movzbl	(%rdx,%rax), %r10d
	movzbl	(%rsi,%rax), %eax
	cmpl	%eax, %r10d
	jne	.Lwjn
	incl	%ecx
	jmp	.Lcmp
.Lmatch:
	jmp	.Lwidn
.Lwjn:
	incl	%ebp
	jmp	.Lwj
.Lwjd:
	leal	1(%r15d), %eax
	addl	%eax, %r8d
.Lwidn:
	incl	%ebx
	jmp	.Lwi
.Lwid:
	movl	%r8d, %eax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	minimumLengthEncoding, .-minimumLengthEncoding
	.bss
	.align	32
ln820:
	.zero	8192
	.section	.note.GNU-stack,"",@progbits
