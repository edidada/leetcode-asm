# LeetCode 487. Max Consecutive Ones II
# int findMaxConsecutiveOnesII(int *nums, int numsSize)

	.text
	.globl	findMaxConsecutiveOnesII
	.type	findMaxConsecutiveOnesII, @function
findMaxConsecutiveOnesII:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%r8d, %r8d
.L487loop:
	cmpl	%esi, %r8d
	jge	.L487done
	movslq	%r8d, %r9
	cmpl	$0, (%rdi,%r9,4)
	jne	.L487shrink
	incl	%edx
.L487shrink:
	cmpl	$1, %edx
	jle	.L487rec
	movslq	%ecx, %r9
	cmpl	$0, (%rdi,%r9,4)
	jne	.L487sl
	decl	%edx
.L487sl:
	incl	%ecx
	jmp	.L487shrink
.L487rec:
	movl	%r8d, %r9d
	subl	%ecx, %r9d
	incl	%r9d
	cmpl	%eax, %r9d
	jle	.L487next
	movl	%r9d, %eax
.L487next:
	incl	%r8d
	jmp	.L487loop
.L487done:
	ret
	.size	findMaxConsecutiveOnesII, .-findMaxConsecutiveOnesII