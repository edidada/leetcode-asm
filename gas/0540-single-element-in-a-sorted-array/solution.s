# LeetCode 540. Single Element in a Sorted Array
# int singleNonDuplicate(int *nums, int numsSize)

	.text
	.globl	singleNonDuplicate
	.type	singleNonDuplicate, @function
singleNonDuplicate:
	xorl	%ecx, %ecx
	leal	-1(%rsi), %edx
.L540loop:
	cmpl	%edx, %ecx
	jge	.L540done
	movl	%ecx, %eax
	addl	%edx, %eax
	shrl	$1, %eax
	movslq	%eax, %r8
	testl	$1, %eax
	jnz	.L540odd
	movl	(%rdi,%r8,4), %r9d
	movl	4(%rdi,%r8,4), %r10d
	cmpl	%r10d, %r9d
	je	.L540epair
	movl	%eax, %edx
	jmp	.L540loop
.L540epair:
	leal	2(%rax), %ecx
	jmp	.L540loop
.L540odd:
	movl	(%rdi,%r8,4), %r9d
	movl	-4(%rdi,%r8,4), %r10d
	cmpl	%r10d, %r9d
	jne	.L540diff
	leal	1(%rax), %ecx
	jmp	.L540loop
.L540diff:
	leal	-1(%rax), %edx
	jmp	.L540loop
.L540done:
	movslq	%ecx, %rcx
	movl	(%rdi,%rcx,4), %eax
	ret
	.size	singleNonDuplicate, .-singleNonDuplicate