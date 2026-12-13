# LeetCode 406. Queue Reconstruction by Height
# int **reconstructQueue(int **people, int peopleSize, int *peopleColSize,
#                        int *returnSize, int **returnColumnSizes)

	.text
	.globl	reconstructQueue
	.type	reconstructQueue, @function
reconstructQueue:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp

	movq	%rdi, %r12
	movl	%esi, %r13d
	movq	%rcx, %r14
	movq	%r8, %r15
	leaq	ord406(%rip), %rbx

	xorl	%ecx, %ecx
.L406init:
	cmpl	%r13d, %ecx
	jge	.L406initd
	movl	%ecx, (%rbx,%rcx,4)
	incl	%ecx
	jmp	.L406init
.L406initd:
	movl	$1, %ebp
.L406si:
	cmpl	%r13d, %ebp
	jge	.L406sd
	movl	(%rbx,%rbp,4), %r11d
	movslq	%r11d, %rax
	movq	(%r12,%rax,8), %r8
	movl	(%r8), %r9d
	movl	4(%r8), %r10d
	movl	%ebp, %ecx
	decl	%ecx
.L406sj:
	cmpl	$0, %ecx
	jl	.L406sp
	movslq	(%rbx,%rcx,4), %rax
	movq	(%r12,%rax,8), %rax
	movl	(%rax), %edx
	cmpl	%r9d, %edx
	jg	.L406ss
	jl	.L406sp
	movl	4(%rax), %edx
	cmpl	%r10d, %edx
	jle	.L406sp
.L406ss:
	movl	(%rbx,%rcx,4), %eax
	movl	%eax, 4(%rbx,%rcx,4)
	decl	%ecx
	jmp	.L406sj
.L406sp:
	movl	%r11d, 4(%rbx,%rcx,4)
	incl	%ebp
	jmp	.L406si
.L406sd:
	leaq	rh406(%rip), %r8
	leaq	rk406(%rip), %r9
	xorl	%ebp, %ebp
.L406ins:
	cmpl	%r13d, %ebp
	jge	.L406insd
	movslq	(%rbx,%rbp,4), %rax
	movq	(%r12,%rax,8), %rdx
	movl	(%rdx), %r10d
	movl	4(%rdx), %r11d
	movl	%ebp, %ecx
.L406sh:
	cmpl	%r11d, %ecx
	jle	.L406pl
	movl	-4(%r8,%rcx,4), %eax
	movl	%eax, (%r8,%rcx,4)
	movl	-4(%r9,%rcx,4), %eax
	movl	%eax, (%r9,%rcx,4)
	decl	%ecx
	jmp	.L406sh
.L406pl:
	movl	%r10d, (%r8,%rcx,4)
	movl	%r11d, (%r9,%rcx,4)
	incl	%ebp
	jmp	.L406ins
.L406insd:
	movl	%r13d, %edi
	shll	$3, %edi
	call	malloc@PLT
	movq	%rax, %rbx
	movl	%r13d, %edi
	shll	$2, %edi
	call	malloc@PLT
	movq	%rax, (%r15)
	movl	%r13d, (%r14)
	xorl	%ebp, %ebp
.L406out:
	cmpl	%r13d, %ebp
	jge	.L406outd
	movl	$8, %edi
	call	malloc@PLT
	movslq	%ebp, %rcx
	movq	%rax, (%rbx,%rcx,8)
	movl	(%r8,%rcx,4), %edx
	movl	%edx, (%rax)
	movl	(%r9,%rcx,4), %edx
	movl	%edx, 4(%rax)
	movq	(%r15), %rdx
	movl	$2, (%rdx,%rcx,4)
	incl	%ebp
	jmp	.L406out
.L406outd:
	movq	%rbx, %rax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	reconstructQueue, .-reconstructQueue

	.bss
	.align	4
ord406:
	.zero	8020
rh406:
	.zero	8020
rk406:
	.zero	8020