# LeetCode 503. Next Greater Element II
# int *nextGreaterElements(int *nums, int numsSize, int *returnSize)

	.text
	.globl	nextGreaterElements
	.type	nextGreaterElements, @function
nextGreaterElements:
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

	movslq	%r13d, %rdi
	shlq	$2, %rdi
	call	malloc@PLT
	movq	%rax, %rbx
	movl	%r13d, (%r14)

	xorl	%ecx, %ecx
.L503init:
	cmpl	%r13d, %ecx
	jge	.L503initd
	movslq	%ecx, %rax
	movl	$-1, (%rbx,%rax,4)
	incl	%ecx
	jmp	.L503init
.L503initd:
	leaq	st503(%rip), %r15
	movl	$-1, %ebp
	xorl	%ecx, %ecx
	movl	%r13d, %r11d
	addl	%r13d, %r11d
.L503loop:
	cmpl	%r11d, %ecx
	jge	.L503done
	movl	%ecx, %r8d
	cmpl	%r13d, %r8d
	jl	.L503idx
	subl	%r13d, %r8d
.L503idx:
	movslq	%r8d, %rax
	movl	(%r12,%rax,4), %r9d
.L503pop:
	testl	%ebp, %ebp
	js	.L503push
	movslq	%ebp, %rax
	movl	(%r15,%rax,4), %r10d
	movslq	%r10d, %rdx
	cmpl	%r9d, (%r12,%rdx,4)
	jge	.L503push
	movl	%r9d, (%rbx,%rdx,4)
	decl	%ebp
	jmp	.L503pop
.L503push:
	cmpl	%r13d, %ecx
	jge	.L503next
	incl	%ebp
	movslq	%ebp, %rax
	movl	%r8d, (%r15,%rax,4)
.L503next:
	incl	%ecx
	jmp	.L503loop
.L503done:
	movq	%rbx, %rax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	nextGreaterElements, .-nextGreaterElements

	.bss
	.align	4
st503:
	.zero	40004