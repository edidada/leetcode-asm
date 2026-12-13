	.text
	.globl	findRightInterval
	.type	findRightInterval, @function
findRightInterval:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	%esi, (%rcx)
	leaq	res436(%rip), %r14
	xorl	%ebx, %ebx
.L436outer:
	cmpl	%r13d, %ebx
	jge	.L436done
	movslq	%ebx, %rcx
	movq	(%r12,%rcx,8), %r8
	movl	4(%r8), %r9d
	movl	$-1, %r10d
	movl	$0x7fffffff, %r11d
	xorl	%ebp, %ebp
.L436inner:
	cmpl	%r13d, %ebp
	jge	.L436innerdone
	movslq	%ebp, %rcx
	movq	(%r12,%rcx,8), %r8
	movl	(%r8), %eax
	cmpl	%r9d, %eax
	jl	.L436next
	cmpl	%r11d, %eax
	jge	.L436next
	movl	%eax, %r11d
	movl	%ebp, %r10d
.L436next:
	incl	%ebp
	jmp	.L436inner
.L436innerdone:
	movslq	%ebx, %rcx
	movl	%r10d, (%r14,%rcx,4)
	incl	%ebx
	jmp	.L436outer
.L436done:
	movq	%r14, %rax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findRightInterval, .-findRightInterval
	.bss
	.align	32
res436:
	.zero	40020
	.section	.note.GNU-stack,"",@progbits
