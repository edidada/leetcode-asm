	.text
	.globl	findMinArrowShots
	.type	findMinArrowShots, @function
findMinArrowShots:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	testl	%r13d, %r13d
	jle	.L452zero
	leaq	st452(%rip), %r14
	leaq	en452(%rip), %r15
	xorl	%ecx, %ecx
.L452load:
	cmpl	%r13d, %ecx
	jge	.L452loaded
	movslq	%ecx, %rax
	movq	(%r12,%rax,8), %r8
	movl	(%r8), %edx
	movl	%edx, (%r14,%rax,4)
	movl	4(%r8), %edx
	movl	%edx, (%r15,%rax,4)
	incl	%ecx
	jmp	.L452load
.L452loaded:
	movl	$1, %ecx
.L452sort:
	cmpl	%r13d, %ecx
	jge	.L452sorted
	movslq	%ecx, %rax
	movl	(%r15,%rax,4), %edx
	movl	(%r14,%rax,4), %r8d
	movl	%ecx, %r9d
.L452ins:
	testl	%r9d, %r9d
	jle	.L452insd
	movslq	%r9d, %rax
	movl	-4(%r15,%rax,4), %r10d
	cmpl	%edx, %r10d
	jle	.L452insd
	movl	%r10d, (%r15,%rax,4)
	movl	-4(%r14,%rax,4), %r11d
	movl	%r11d, (%r14,%rax,4)
	decl	%r9d
	jmp	.L452ins
.L452insd:
	movslq	%r9d, %rax
	movl	%edx, (%r15,%rax,4)
	movl	%r8d, (%r14,%rax,4)
	incl	%ecx
	jmp	.L452sort
.L452sorted:
	movl	$1, %eax
	movl	(%r15), %r8d
	movl	$1, %ecx
.L452scan:
	cmpl	%r13d, %ecx
	jge	.L452done
	movslq	%ecx, %rdx
	movl	(%r14,%rdx,4), %r9d
	cmpl	%r8d, %r9d
	jle	.L452next
	incl	%eax
	movl	(%r15,%rdx,4), %r8d
.L452next:
	incl	%ecx
	jmp	.L452scan
.L452done:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
.L452zero:
	xorl	%eax, %eax
	jmp	.L452done
	.size	findMinArrowShots, .-findMinArrowShots
	.bss
	.align	32
st452:
	.zero	40020
en452:
	.zero	40020
	.section	.note.GNU-stack,"",@progbits
