# LeetCode 547. Number of Provinces
# int findCircleNum(int **isConnected, int n, int *isConnectedColSize)

	.text
	.globl	findCircleNum
	.type	findCircleNum, @function
findCircleNum:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	vis547(%rip), %r14
	leaq	st547(%rip), %r15

	xorl	%ecx, %ecx
.L547z:
	cmpl	%r13d, %ecx
	jge	.L547zd
	movslq	%ecx, %rax
	movl	$0, (%r14,%rax,4)
	incl	%ecx
	jmp	.L547z
.L547zd:
	xorl	%ebp, %ebp
	xorl	%ebx, %ebx
.L547outer:
	cmpl	%r13d, %ebx
	jge	.L547done
	movslq	%ebx, %rax
	cmpl	$0, (%r14,%rax,4)
	jne	.L547next
	incl	%ebp
	movl	$1, (%r14,%rax,4)
	movl	%ebx, (%r15)
	movl	$1, %r8d
.L547dfs:
	testl	%r8d, %r8d
	jz	.L547next
	decl	%r8d
	movslq	%r8d, %rax
	movl	(%r15,%rax,4), %r9d
	xorl	%r10d, %r10d
.L547adj:
	cmpl	%r13d, %r10d
	jge	.L547dfs
	movslq	%r9d, %rax
	movq	(%r12,%rax,8), %rdx
	movslq	%r10d, %rax
	cmpl	$0, (%rdx,%rax,4)
	je	.L547an
	movslq	%r10d, %rax
	cmpl	$0, (%r14,%rax,4)
	jne	.L547an
	movl	$1, (%r14,%rax,4)
	movslq	%r8d, %rax
	movl	%r10d, (%r15,%rax,4)
	incl	%r8d
.L547an:
	incl	%r10d
	jmp	.L547adj
.L547next:
	incl	%ebx
	jmp	.L547outer
.L547done:
	movl	%ebp, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findCircleNum, .-findCircleNum

	.bss
	.align	4
vis547:
	.zero	804
st547:
	.zero	804