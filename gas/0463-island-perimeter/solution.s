# LeetCode 463. Island Perimeter
# int islandPerimeter(int **grid, int gridSize, int *gridColSize)

	.text
	.globl	islandPerimeter
	.type	islandPerimeter, @function
islandPerimeter:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	(%rdx), %r14d

	xorl	%r15d, %r15d
	xorl	%ebx, %ebx
.L463row:
	cmpl	%r13d, %ebx
	jge	.L463done
	xorl	%ebp, %ebp
.L463col:
	cmpl	%r14d, %ebp
	jge	.L463rd
	movq	(%r12,%rbx,8), %rax
	cmpl	$1, (%rax,%rbp,4)
	jne	.L463nx
	addl	$4, %r15d
	testl	%ebx, %ebx
	jz	.L463left
	movq	-8(%r12,%rbx,8), %rdx
	cmpl	$1, (%rdx,%rbp,4)
	jne	.L463left
	subl	$2, %r15d
.L463left:
	testl	%ebp, %ebp
	jz	.L463nx
	movq	(%r12,%rbx,8), %rdx
	cmpl	$1, -4(%rdx,%rbp,4)
	jne	.L463nx
	subl	$2, %r15d
.L463nx:
	incl	%ebp
	jmp	.L463col
.L463rd:
	incl	%ebx
	jmp	.L463row
.L463done:
	movl	%r15d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	islandPerimeter, .-islandPerimeter