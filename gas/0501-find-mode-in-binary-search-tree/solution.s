# LeetCode 501. Find Mode in Binary Search Tree
# int *findMode(struct TreeNode *root, int *returnSize)

	.text
in501:
	testq	%rdi, %rdi
	jz	.L501rret
	pushq	%rbx
	movq	%rdi, %rbx
	movq	8(%rbx), %rdi
	call	in501
	movl	n501(%rip), %eax
	movl	(%rbx), %edx
	leaq	v501(%rip), %rcx
	movl	%edx, (%rcx,%rax,4)
	incl	n501(%rip)
	movq	16(%rbx), %rdi
	call	in501
	popq	%rbx
.L501rret:
	ret

	.globl	findMode
	.type	findMode, @function
findMode:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp

	movq	%rsi, (%rsp)
	movl	$0, n501(%rip)
	call	in501

	leaq	v501(%rip), %r12
	movl	n501(%rip), %r13d
	xorl	%r14d, %r14d
	xorl	%ebx, %ebx
.L501p1:
	cmpl	%r13d, %ebx
	jge	.L501p1d
	movl	%ebx, %ecx
	movl	$1, %r8d
.L501r1:
	leal	1(%rcx), %edx
	cmpl	%r13d, %edx
	jge	.L501r1d
	movslq	%ecx, %rax
	movslq	%edx, %rdx
	movl	(%r12,%rax,4), %esi
	cmpl	(%r12,%rdx,4), %esi
	jne	.L501r1d
	incl	%r8d
	incl	%ecx
	jmp	.L501r1
.L501r1d:
	cmpl	%r14d, %r8d
	jle	.L501n1
	movl	%r8d, %r14d
.L501n1:
	incl	%ecx
	movl	%ecx, %ebx
	jmp	.L501p1
.L501p1d:
	xorl	%ebp, %ebp
	xorl	%ebx, %ebx
.L501p2:
	cmpl	%r13d, %ebx
	jge	.L501p2d
	movl	%ebx, %ecx
	movl	$1, %r8d
.L501r2:
	leal	1(%rcx), %edx
	cmpl	%r13d, %edx
	jge	.L501r2d
	movslq	%ecx, %rax
	movslq	%edx, %rdx
	movl	(%r12,%rax,4), %esi
	cmpl	(%r12,%rdx,4), %esi
	jne	.L501r2d
	incl	%r8d
	incl	%ecx
	jmp	.L501r2
.L501r2d:
	cmpl	%r14d, %r8d
	jne	.L501n2
	incl	%ebp
.L501n2:
	incl	%ecx
	movl	%ecx, %ebx
	jmp	.L501p2
.L501p2d:
	movslq	%ebp, %rdi
	shlq	$2, %rdi
	call	malloc@PLT
	movq	%rax, %r15
	movq	(%rsp), %rax
	movl	%ebp, (%rax)

	xorl	%r9d, %r9d
	xorl	%ebx, %ebx
.L501p3:
	cmpl	%r13d, %ebx
	jge	.L501done
	movl	%ebx, %ecx
	movl	$1, %r8d
.L501r3:
	leal	1(%rcx), %edx
	cmpl	%r13d, %edx
	jge	.L501r3d
	movslq	%ecx, %rax
	movslq	%edx, %rdx
	movl	(%r12,%rax,4), %esi
	cmpl	(%r12,%rdx,4), %esi
	jne	.L501r3d
	incl	%r8d
	incl	%ecx
	jmp	.L501r3
.L501r3d:
	cmpl	%r14d, %r8d
	jne	.L501n3
	movslq	%ebx, %rax
	movl	(%r12,%rax,4), %esi
	movslq	%r9d, %rdx
	movl	%esi, (%r15,%rdx,4)
	incl	%r9d
.L501n3:
	incl	%ecx
	movl	%ecx, %ebx
	jmp	.L501p3
.L501done:
	movq	%r15, %rax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findMode, .-findMode

	.bss
	.align	4
v501:
	.zero	40020
n501:
	.zero	4