# 517. Super Washing Machines
# int findMinMoves(int *machines, int machinesSize)
# 总和必须整除；答案取 max(|前缀和|, max(m-avg))。
	.text
	.globl	findMinMoves
findMinMoves:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp
	movl	%esi, %r12d
	movq	%rdi, %r13
	xorq	%r14, %r14
	xorl	%ecx, %ecx
.L517_s:
	cmpl	%r12d, %ecx
	jge	.L517_sd
	movslq	(%r13,%rcx,4), %rax
	addq	%rax, %r14
	incl	%ecx
	jmp	.L517_s
.L517_sd:
	movq	%r14, %rax
	cqto
	movslq	%r12d, %rcx
	idivq	%rcx
	testq	%rdx, %rdx
	jne	.L517_no
	movq	%rax, %r15
	xorq	%rbx, %rbx
	xorq	%r8, %r8
	xorl	%ecx, %ecx
.L517_l:
	cmpl	%r12d, %ecx
	jge	.L517_ld
	movslq	(%r13,%rcx,4), %rax
	addq	%rax, %rbx
	subq	%r15, %rbx
	movq	%rbx, %rdx
	testq	%rdx, %rdx
	jns	.L517_p
	negq	%rdx
.L517_p:
	cmpq	%r8, %rdx
	jle	.L517_p2
	movq	%rdx, %r8
.L517_p2:
	subq	%r15, %rax
	cmpq	%r8, %rax
	jle	.L517_n
	movq	%rax, %r8
.L517_n:
	incl	%ecx
	jmp	.L517_l
.L517_ld:
	movl	%r8d, %eax
	jmp	.L517_out
.L517_no:
	movl	$-1, %eax
.L517_out:
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.section .note.GNU-stack,"",@progbits