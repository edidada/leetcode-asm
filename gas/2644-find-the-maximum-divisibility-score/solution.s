# LeetCode 2644. Find the Maximum Divisibility Score
# int maxDivScore(int *nums, int numsSize, int *divisors, int divisorsSize)
# 每个除数统计能整除 nums[i] 的个数；分数更高者胜，同分取较小除数。

	.text
	.globl	maxDivScore
maxDivScore:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	movq	%rdi, %r12
	movl	%esi, %r13d
	movq	%rdx, %r14
	movl	%ecx, %ebp
	movl	$-1, %r8d
	movl	$0x7fffffff, %r9d
	xorl	%ebx, %ebx
.L2644_dloop:
	cmpl	%ebp, %ebx
	jge	.L2644_done
	movl	(%r14,%rbx,4), %r10d
	testl	%r10d, %r10d
	jz	.L2644_next
	xorl	%r11d, %r11d
	xorl	%ecx, %ecx
.L2644_nloop:
	cmpl	%r13d, %ecx
	jge	.L2644_score
	movl	(%r12,%rcx,4), %eax
	xorl	%edx, %edx
	divl	%r10d
	testl	%edx, %edx
	jnz	.L2644_ncont
	incl	%r11d
.L2644_ncont:
	incl	%ecx
	jmp	.L2644_nloop
.L2644_score:
	cmpl	%r8d, %r11d
	jg	.L2644_better
	jl	.L2644_next
	cmpl	%r9d, %r10d
	jge	.L2644_next
.L2644_better:
	movl	%r11d, %r8d
	movl	%r10d, %r9d
.L2644_next:
	incl	%ebx
	jmp	.L2644_dloop
.L2644_done:
	movl	%r9d, %eax
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret

	.section .note.GNU-stack,"",@progbits