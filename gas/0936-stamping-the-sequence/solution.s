	.text
	.globl	movesToStamp
	.type	movesToStamp, @function
movesToStamp:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movq	%rsi, %r13
	movq	%rdx, %r14
	leaq	buf936(%rip), %rbx
	xorl	%r15d, %r15d
.L936ln:
	cmpb	$0, (%r13,%r15)
	je	.L936lnd
	incl	%r15d
	jmp	.L936ln
.L936lnd:
	xorl	%ebp, %ebp
.L936lm:
	cmpb	$0, (%r12,%rbp)
	je	.L936lmd
	incl	%ebp
	jmp	.L936lm
.L936lmd:
	movl	$0, (%r14)
	cmpl	%r15d, %ebp
	jg	.L936end
	xorl	%ecx, %ecx
.L936cpy:
	cmpl	%r15d, %ecx
	jge	.L936cpyd
	movb	(%r13,%rcx), %al
	movb	%al, (%rbx,%rcx)
	incl	%ecx
	jmp	.L936cpy
.L936cpyd:
	movb	$0, (%rbx,%rcx)
	xorl	%r8d, %r8d
.L936loop:
	xorl	%r9d, %r9d
	movl	%r15d, %r10d
	subl	%ebp, %r10d
.L936il:
	testl	%r10d, %r10d
	js	.L936ild
	xorl	%ecx, %ecx
	xorl	%r11d, %r11d
	movl	$1, %edi
.L936cl:
	cmpl	%ebp, %ecx
	jge	.L936cld
	movl	%r10d, %eax
	addl	%ecx, %eax
	movslq	%eax, %rax
	movb	(%rbx,%rax), %dl
	cmpb	$63, %dl
	je	.L936next
	movslq	%ecx, %rax
	cmpb	(%r12,%rax), %dl
	jne	.L936bad
	incl	%r11d
.L936next:
	incl	%ecx
	jmp	.L936cl
.L936bad:
	xorl	%edi, %edi
.L936cld:
	testl	%edi, %edi
	je	.L936ic
	testl	%r11d, %r11d
	je	.L936ic
	xorl	%ecx, %ecx
.L936mk:
	cmpl	%ebp, %ecx
	jge	.L936mkd
	movl	%r10d, %eax
	addl	%ecx, %eax
	movslq	%eax, %rax
	movb	$63, (%rbx,%rax)
	incl	%ecx
	jmp	.L936mk
.L936mkd:
	leaq	res936(%rip), %rdx
	movslq	%r8d, %rax
	movl	%r10d, (%rdx,%rax,4)
	incl	%r8d
	movl	$1, %r9d
.L936ic:
	decl	%r10d
	jmp	.L936il
.L936ild:
	testl	%r9d, %r9d
	jne	.L936loop
	xorl	%ecx, %ecx
.L936chk:
	cmpl	%r15d, %ecx
	jge	.L936chkd
	cmpb	$63, (%rbx,%rcx)
	jne	.L936fail
	incl	%ecx
	jmp	.L936chk
.L936chkd:
	xorl	%ecx, %ecx
	movl	%r8d, %r11d
	decl	%r11d
.L936rv:
	cmpl	%r11d, %ecx
	jge	.L936rvd
	leaq	res936(%rip), %rdx
	movslq	%ecx, %rax
	movl	(%rdx,%rax,4), %esi
	movslq	%r11d, %rax
	movl	(%rdx,%rax,4), %edi
	movslq	%ecx, %rax
	movl	%edi, (%rdx,%rax,4)
	movslq	%r11d, %rax
	movl	%esi, (%rdx,%rax,4)
	incl	%ecx
	decl	%r11d
	jmp	.L936rv
.L936rvd:
	movl	%r8d, (%r14)
	leaq	res936(%rip), %rax
	jmp	.L936ret
.L936fail:
	movl	$0, (%r14)
	leaq	res936(%rip), %rax
	jmp	.L936ret
.L936end:
	movl	$0, (%r14)
	leaq	res936(%rip), %rax
.L936ret:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	movesToStamp, .-movesToStamp
	.bss
	.align	32
buf936:
	.zero	1002
res936:
	.zero	4000
	.section	.note.GNU-stack,"",@progbits