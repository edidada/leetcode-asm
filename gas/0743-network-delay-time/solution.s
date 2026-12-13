	.text
	.globl	networkDelayTime
	.type	networkDelayTime, @function
networkDelayTime:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	%ecx, %r14d
	movl	%r8d, %r15d
	leaq	mat743(%rip), %rbx
	movl	%r14d, %ecx
	imull	%r14d, %ecx
	movl	$100000000, %eax
.L743zm:
	movl	%eax, -4(%rbx,%rcx,4)
	decl	%ecx
	jne	.L743zm
	xorl	%ecx, %ecx
.L743zdiag:
	cmpl	%r14d, %ecx
	jge	.L743zd
	movl	%ecx, %eax
	imull	%r14d, %eax
	addl	%ecx, %eax
	movslq	%eax, %rax
	movl	$0, (%rbx,%rax,4)
	incl	%ecx
	jmp	.L743zdiag
.L743zd:
	xorl	%ecx, %ecx
.L743fill:
	cmpl	%r13d, %ecx
	jge	.L743fild
	movslq	%ecx, %rax
	movq	(%r12,%rax,8), %rdx
	movl	(%rdx), %eax
	decl	%eax
	movl	4(%rdx), %esi
	decl	%esi
	imull	%r14d, %eax
	addl	%esi, %eax
	movslq	%eax, %rax
	movl	8(%rdx), %esi
	movl	%esi, (%rbx,%rax,4)
	incl	%ecx
	jmp	.L743fill
.L743fild:
	leaq	d743(%rip), %rbp
	movl	%r14d, %ecx
	movl	$100000000, %eax
.L743zdd:
	movl	%eax, -4(%rbp,%rcx,4)
	decl	%ecx
	jne	.L743zdd
	leaq	vis743(%rip), %rdi
	movl	%r14d, %ecx
.L743zv:
	movl	$0, -4(%rdi,%rcx,4)
	decl	%ecx
	jne	.L743zv
	movl	%r15d, %eax
	decl	%eax
	movslq	%eax, %rax
	movl	$0, (%rbp,%rax,4)
	xorl	%r8d, %r8d
.L743out:
	cmpl	%r14d, %r8d
	jge	.L743outd
	movl	$-1, %r9d
	movl	$100000000, %r10d
	xorl	%ecx, %ecx
.L743pk:
	cmpl	%r14d, %ecx
	jge	.L743pkd
	movslq	%ecx, %rax
	cmpl	$0, (%rdi,%rax,4)
	jne	.L743pkn
	movl	(%rbp,%rax,4), %edx
	cmpl	%r10d, %edx
	jge	.L743pkn
	movl	%edx, %r10d
	movl	%ecx, %r9d
.L743pkn:
	incl	%ecx
	jmp	.L743pk
.L743pkd:
	cmpl	$0, %r9d
	jl	.L743outd
	movslq	%r9d, %rax
	movl	$1, (%rdi,%rax,4)
	movl	%r9d, %r11d
	imull	%r14d, %r11d
	xorl	%ecx, %ecx
.L743rl:
	cmpl	%r14d, %ecx
	jge	.L743rld
	movslq	%ecx, %rax
	cmpl	$0, (%rdi,%rax,4)
	jne	.L743rln
	movl	%r11d, %edx
	addl	%ecx, %edx
	movslq	%edx, %rdx
	movl	(%rbx,%rdx,4), %edx
	cmpl	$100000000, %edx
	je	.L743rln
	addl	%r10d, %edx
	movslq	%ecx, %rax
	cmpl	(%rbp,%rax,4), %edx
	jge	.L743rln
	movl	%edx, (%rbp,%rax,4)
.L743rln:
	incl	%ecx
	jmp	.L743rl
.L743rld:
	incl	%r8d
	jmp	.L743out
.L743outd:
	xorl	%ecx, %ecx
	xorl	%r9d, %r9d
.L743mx:
	cmpl	%r14d, %ecx
	jge	.L743mxd
	movslq	%ecx, %rax
	movl	(%rbp,%rax,4), %eax
	cmpl	$100000000, %eax
	je	.L743neg
	cmpl	%r9d, %eax
	jle	.L743mxn
	movl	%eax, %r9d
.L743mxn:
	incl	%ecx
	jmp	.L743mx
.L743neg:
	movl	$-1, %eax
	jmp	.L743ret
.L743mxd:
	movl	%r9d, %eax
.L743ret:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	networkDelayTime, .-networkDelayTime
	.bss
	.align	32
mat743:
	.zero	40804
d743:
	.zero	404
vis743:
	.zero	404
	.section	.note.GNU-stack,"",@progbits