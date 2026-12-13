# LeetCode 561. Array Partition
# int arrayPairSum(int *nums, int numsSize)

	.text
cmp561:
	movl	(%rdi), %eax
	subl	(%rsi), %eax
	ret

	.globl	arrayPairSum
	.type	arrayPairSum, @function
arrayPairSum:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	subq	$16, %rsp

	movq	%rdi, %r12
	movl	%esi, %r13d

	movq	%r12, %rdi
	movslq	%r13d, %rsi
	movl	$4, %edx
	leaq	cmp561(%rip), %rcx
	call	qsort@PLT

	xorl	%eax, %eax
	xorl	%ecx, %ecx
.L561sum:
	cmpl	%r13d, %ecx
	jge	.L561done
	movslq	%ecx, %rdx
	addl	(%r12,%rdx,4), %eax
	addl	$2, %ecx
	jmp	.L561sum
.L561done:
	addq	$16, %rsp
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	arrayPairSum, .-arrayPairSum