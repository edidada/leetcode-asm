# LeetCode 509. Fibonacci Number
# int fib(int n)

	.text
	.globl	fib
	.type	fib, @function
fib:
	cmpl	$2, %edi
	jl	.L509small
	xorl	%eax, %eax
	movl	$1, %ecx
	movl	$2, %edx
.L509loop:
	movl	%eax, %r8d
	addl	%ecx, %r8d
	movl	%ecx, %eax
	movl	%r8d, %ecx
	incl	%edx
	cmpl	%edi, %edx
	jle	.L509loop
	movl	%ecx, %eax
	ret
.L509small:
	movl	%edi, %eax
	ret
	.size	fib, .-fib