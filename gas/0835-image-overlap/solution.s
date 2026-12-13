	.text
	.globl	largestOverlap
	.type	largestOverlap, @function
largestOverlap:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	movq	%rcx, %r14
	leaq	ones835(%rip), %r11
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
.L835ra:
	cmpl	%r13d, %ecx
	jge	.L835rab
	movslq	%ecx, %rax
	movq	(%r12,%rax,8), %rdx
	xorl	%r9d, %r9d
.L835raj:
	cmpl	%r13d, %r9d
	jge	.L835ran
	movslq	%r9d, %rax
	cmpl	$0, (%rdx,%rax,4)
	je	.L835ranx
	movl	%ecx, (%r11,%r8,4)
	movl	%r9d, 16384(%r11,%r8,4)
	incq	%r8
.L835ranx:
	incl	%r9d
	jmp	.L835raj
.L835ran:
	incl	%ecx
	jmp	.L835ra
.L835rab:
	movl	%r8d, %r15d
	xorl	%r10d, %r10d
	xorl	%ecx, %ecx
.L835rb:
	cmpl	%r13d, %ecx
	jge	.L835rbb
	movslq	%ecx, %rax
	movq	(%r14,%rax,8), %rdx
	xorl	%r9d, %r9d
.L835rbj:
	cmpl	%r13d, %r9d
	jge	.L835rbn
	movslq	%r9d, %rax
	cmpl	$0, (%rdx,%rax,4)
	je	.L835rbnx
	movl	%ecx, 32768(%r11,%r10,4)
	movl	%r9d, 49152(%r11,%r10,4)
	incq	%r10
.L835rbnx:
	incl	%r9d
	jmp	.L835rbj
.L835rbn:
	incl	%ecx
	jmp	.L835rb
.L835rbb:
	movl	%r10d, %ebp
	xorl	%ebx, %ebx
	movl	%r13d, %esi
	decl	%esi
	negl	%esi
.L835dx:
	cmpl	%r13d, %esi
	jge	.L835dxd
	movl	%r13d, %edx
	decl	%edx
	negl	%edx
.L835dy:
	cmpl	%r13d, %edx
	jge	.L835dyd
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
.L835pi:
	cmpl	%r15d, %ecx
	jge	.L835pid
	movslq	%ecx, %rax
	movl	(%r11,%rax,4), %r8d
	addl	%esi, %r8d
	movl	16384(%r11,%rax,4), %edi
	addl	%edx, %edi
	xorl	%r10d, %r10d
.L835pj:
	cmpl	%ebp, %r10d
	jge	.L835pin
	movslq	%r10d, %rax
	cmpl	32768(%r11,%rax,4), %r8d
	jne	.L835pjn
	cmpl	49152(%r11,%rax,4), %edi
	jne	.L835pjn
	incl	%r9d
.L835pjn:
	incl	%r10d
	jmp	.L835pj
.L835pin:
	incl	%ecx
	jmp	.L835pi
.L835pid:
	cmpl	%ebx, %r9d
	jle	.L835dyn
	movl	%r9d, %ebx
.L835dyn:
	incl	%edx
	jmp	.L835dy
.L835dyd:
	incl	%esi
	jmp	.L835dx
.L835dxd:
	movl	%ebx, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	largestOverlap, .-largestOverlap
	.bss
	.align	32
ones835:
	.zero	65536
	.section	.note.GNU-stack,"",@progbits