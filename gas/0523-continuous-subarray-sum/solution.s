	.text
	.globl	checkSubarraySum
	.type	checkSubarraySum, @function
checkSubarraySum:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	%edx, %r14d
	cmpl	$2, %r13d
	jl	.L523no
	testl	%r14d, %r14d
	je	.L523no
	leaq	used523(%rip), %r15
	leaq	key523(%rip), %rbx
	leaq	idx523(%rip), %rbp
	xorl	%ecx, %ecx
.L523z:
	movl	$0, (%r15,%rcx,4)
	incl	%ecx
	cmpl	$16384, %ecx
	jl	.L523z
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
.L523loop:
	cmpl	%r13d, %r9d
	jge	.L523no
	movl	(%r12,%r9,4), %eax
	cltd
	idivl	%r14d
	addl	%edx, %r8d
	movl	%r8d, %eax
	cltd
	idivl	%r14d
	movl	%edx, %r8d
	movl	%r8d, %eax
	movl	$2654435761, %edx
	imull	%edx, %eax
	andl	$16383, %eax
	movl	$8, %ecx
.L523probe:
	cmpl	$0, (%r15,%rax,4)
	je	.L523insert
	cmpl	%r8d, (%rbx,%rax,4)
	je	.L523found
	incl	%eax
	andl	$16383, %eax
	decl	%ecx
	jnz	.L523probe
	jmp	.L523insert
.L523found:
	movl	(%rbp,%rax,4), %edx
	movl	%r9d, %ecx
	subl	%edx, %ecx
	cmpl	$2, %ecx
	jge	.L523yes
	jmp	.L523next
.L523insert:
	movl	$1, (%r15,%rax,4)
	movl	%r8d, (%rbx,%rax,4)
	movl	%r9d, (%rbp,%rax,4)
.L523next:
	incl	%r9d
	jmp	.L523loop
.L523yes:
	movl	$1, %eax
	jmp	.L523ret
.L523no:
	xorl	%eax, %eax
.L523ret:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	checkSubarraySum, .-checkSubarraySum
	.bss
	.align	32
used523:
	.zero	65536
key523:
	.zero	65536
idx523:
	.zero	65536
	.section	.note.GNU-stack,"",@progbits