	.text
	.globl	findSubsequences
	.type	findSubsequences, @function
findSubsequences:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	movq	%rdi, nptr491(%rip)
	movl	%esi, n491(%rip)
	movq	%rdx, rs491(%rip)
	movq	%rcx, rcs491(%rip)
	movl	$0, cnt491(%rip)
	movl	$0, stamp491(%rip)
	leaq	used491(%rip), %rdi
	xorl	%eax, %eax
	movl	$201, %ecx
.L491zero:
	movl	%eax, (%rdi)
	addq	$4, %rdi
	decl	%ecx
	jnz	.L491zero
	xorl	%edi, %edi
	xorl	%esi, %esi
	call	dfs491
	movl	cnt491(%rip), %eax
	movq	rs491(%rip), %rdx
	movl	%eax, (%rdx)
	movq	rcs491(%rip), %rdx
	leaq	cols491(%rip), %rcx
	movq	%rcx, (%rdx)
	leaq	rows491(%rip), %rax
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	findSubsequences, .-findSubsequences

dfs491:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movl	%edi, %r14d
	movl	%esi, %ebp
	incl	stamp491(%rip)
	movl	stamp491(%rip), %r15d
	movl	%r14d, %ebx
.L491loop:
	movq	nptr491(%rip), %r12
	cmpl	n491(%rip), %ebx
	jge	.L491done
	movslq	%ebx, %rax
	movl	(%r12,%rax,4), %ecx
	leaq	used491(%rip), %rdx
	movslq	%ecx, %r8
	addq	$100, %r8
	cmpl	%r15d, (%rdx,%r8,4)
	je	.L491next
	movl	%r15d, (%rdx,%r8,4)
	testl	%ebp, %ebp
	je	.L491ok
	leaq	path491(%rip), %r9
	movslq	%ebp, %r10
	movl	-4(%r9,%r10,4), %eax
	cmpl	%eax, %ecx
	jl	.L491next
.L491ok:
	leaq	path491(%rip), %r9
	movslq	%ebp, %r10
	movl	%ecx, (%r9,%r10,4)
	incl	%ebp
	cmpl	$2, %ebp
	jl	.L491norec
	movl	cnt491(%rip), %eax
	movslq	%eax, %rsi
	imulq	$240, %rsi, %rdx
	leaq	flat491(%rip), %rdi
	addq	%rdx, %rdi
	leaq	rows491(%rip), %rdx
	movq	%rdi, (%rdx,%rsi,8)
	leaq	cols491(%rip), %rdx
	movl	%ebp, (%rdx,%rsi,4)
	xorl	%ecx, %ecx
.L491copy:
	cmpl	%ebp, %ecx
	jge	.L491copyd
	leaq	path491(%rip), %rax
	movslq	%ecx, %r10
	movl	(%rax,%r10,4), %r11d
	movl	%r11d, (%rdi,%r10,4)
	incl	%ecx
	jmp	.L491copy
.L491copyd:
	incl	cnt491(%rip)
.L491norec:
	movl	%ebx, %edi
	incl	%edi
	movl	%ebp, %esi
	call	dfs491
	decl	%ebp
.L491next:
	incl	%ebx
	jmp	.L491loop
.L491done:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.bss
	.align	8
nptr491:
	.zero	8
n491:
	.zero	4
rs491:
	.zero	8
rcs491:
	.zero	8
cnt491:
	.zero	4
stamp491:
	.zero	4
used491:
	.zero	804
path491:
	.zero	128
flat491:
	.zero	1200000
rows491:
	.zero	262144
cols491:
	.zero	131072
	.section	.note.GNU-stack,"",@progbits
