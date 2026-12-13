	.text
	.globl	findShortestSubArray
	.type	findShortestSubArray, @function
findShortestSubArray:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	leaq	first697(%rip), %rbx
	leaq	cnt697(%rip), %r12
	leaq	last697(%rip), %r13
	movl	$49999, %ecx
.L697init:
	movl	$-1, (%rbx,%rcx,4)
	movl	$0, (%r12,%rcx,4)
	decl	%ecx
	jns	.L697init
	xorl	%ecx, %ecx
.L697scan:
	cmpl	%esi, %ecx
	jge	.L697agg
	movslq	%ecx, %rax
	movl	(%rdi,%rax,4), %edx
	movslq	%edx, %rdx
	cmpl	$-1, (%rbx,%rdx,4)
	jne	.L697seen
	movl	%ecx, (%rbx,%rdx,4)
.L697seen:
	incl	(%r12,%rdx,4)
	movl	%ecx, (%r13,%rdx,4)
	incl	%ecx
	jmp	.L697scan
.L697agg:
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
.L697m1:
	cmpl	$50000, %ecx
	jge	.L697m2s
	movl	(%r12,%rcx,4), %eax
	cmpl	%r8d, %eax
	jle	.L697m1n
	movl	%eax, %r8d
.L697m1n:
	incl	%ecx
	jmp	.L697m1
.L697m2s:
	movl	$0x7fffffff, %r9d
	xorl	%ecx, %ecx
.L697m2:
	cmpl	$50000, %ecx
	jge	.L697done
	cmpl	%r8d, (%r12,%rcx,4)
	jne	.L697m2n
	movl	(%r13,%rcx,4), %eax
	subl	(%rbx,%rcx,4), %eax
	incl	%eax
	cmpl	%r9d, %eax
	jge	.L697m2n
	movl	%eax, %r9d
.L697m2n:
	incl	%ecx
	jmp	.L697m2
.L697done:
	movl	%r9d, %eax
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	findShortestSubArray, .-findShortestSubArray
	.bss
	.align	32
first697:
	.zero	200000
cnt697:
	.zero	200000
last697:
	.zero	200000
	.section	.note.GNU-stack,"",@progbits
