# LeetCode 563. Binary Tree Tilt
# int findTilt(struct TreeNode *root)

	.text
post563:
	testq	%rdi, %rdi
	jz	.L563zero
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	movq	%rdi, %rbx
	movq	8(%rbx), %rdi
	call	post563
	movl	%eax, %r12d
	movq	16(%rbx), %rdi
	call	post563
	movl	%eax, %r13d
	movl	%r12d, %eax
	subl	%r13d, %eax
	jns	.L563abs
	negl	%eax
.L563abs:
	addl	%eax, tilt563(%rip)
	movl	%r12d, %eax
	addl	%r13d, %eax
	addl	(%rbx), %eax
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
.L563zero:
	xorl	%eax, %eax
	ret

	.globl	findTilt
	.type	findTilt, @function
findTilt:
	movl	$0, tilt563(%rip)
	call	post563
	movl	tilt563(%rip), %eax
	ret
	.size	findTilt, .-findTilt

	.bss
	.align	4
tilt563:
	.zero	4