# LeetCode 496. Next Greater Element I
# int *nextGreaterElement(int *nums1, int nums1Size, int *nums2, int nums2Size, int *returnSize)

	.text
	.globl	nextGreaterElement
	.type	nextGreaterElement, @function
nextGreaterElement:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp

	movq	%rdi, %r12
	movl	%esi, %r13d
	movq	%rdx, %r14
	movl	%ecx, %r15d
	movq	%r8, %rbp

	movslq	%r13d, %rdi
	shlq	$2, %rdi
	call	malloc@PLT
	movq	%rax, %rbx
	movl	%r13d, (%rbp)

	xorl	%ecx, %ecx
.L496outer:
	cmpl	%r13d, %ecx
	jge	.L496done
	movslq	%ecx, %r8
	movl	(%r12,%r8,4), %r9d
	xorl	%r10d, %r10d
.L496find:
	cmpl	%r15d, %r10d
	jge	.L496none
	movslq	%r10d, %rax
	cmpl	%r9d, (%r14,%rax,4)
	je	.L496scan
	incl	%r10d
	jmp	.L496find
.L496scan:
	incl	%r10d
.L496sloop:
	cmpl	%r15d, %r10d
	jge	.L496none
	movslq	%r10d, %rax
	movl	(%r14,%rax,4), %r11d
	cmpl	%r9d, %r11d
	jg	.L496hit
	incl	%r10d
	jmp	.L496sloop
.L496hit:
	movslq	%ecx, %rax
	movl	%r11d, (%rbx,%rax,4)
	jmp	.L496next
.L496none:
	movslq	%ecx, %rax
	movl	$-1, (%rbx,%rax,4)
.L496next:
	incl	%ecx
	jmp	.L496outer
.L496done:
	movq	%rbx, %rax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	nextGreaterElement, .-nextGreaterElement