# LeetCode 485. Max Consecutive Ones
# int findMaxConsecutiveOnes(int *nums, int numsSize)

	.text
	.globl	findMaxConsecutiveOnes
	.type	findMaxConsecutiveOnes, @function
findMaxConsecutiveOnes:
	xorl	%eax, %eax
	xorl	%edx, %edx
	xorl	%ecx, %ecx
.L485loop:
	cmpl	%esi, %ecx
	jge	.L485done
	movslq	%ecx, %r8
	cmpl	$1, (%rdi,%r8,4)
	jne	.L485reset
	incl	%edx
	cmpl	%eax, %edx
	jle	.L485next
	movl	%edx, %eax
	jmp	.L485next
.L485reset:
	xorl	%edx, %edx
.L485next:
	incl	%ecx
	jmp	.L485loop
.L485done:
	ret
	.size	findMaxConsecutiveOnes, .-findMaxConsecutiveOnes