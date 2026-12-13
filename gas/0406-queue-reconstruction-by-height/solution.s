# LeetCode 406. Queue Reconstruction by Height
# int **reconstructQueue(int **people, int peopleSize, int *peopleColSize,
#                        int *returnSize, int **returnColumnSizes)
#
# 每个元素打包成 64 位键 (key = ((h 取反) << 32) | k)，按无符号升序即「身高降序、k 升序」；
# 排序后依次把元素插入到第 k 个位置（按 8 字节整体搬移）。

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
	leaq	keys406(%rip), %rbx

	xorl	%ecx, %ecx
.Lk_build:
	cmpl	%r13d, %ecx
	jge	.Lk_built
	movslq	%ecx, %rdx
	movq	(%r12,%rdx,8), %rax
	movl	(%rax), %r8d
	movl	4(%rax), %r9d
	movl	$0xffffffff, %r10d
	subl	%r8d, %r10d
	shlq	$32, %r10
	movl	%r9d, %eax
	orq	%r10, %rax
	movq	%rax, (%rbx,%rdx,8)
	incl	%ecx
	jmp	.Lk_build
.Lk_built:
	movl	$1, %ebp
.Ls_i:
	cmpl	%r13d, %ebp
	jge	.Ls_done
	movslq	%ebp, %rdx
	movq	(%rbx,%rdx,8), %r11
	movl	%ebp, %ecx
	decl	%ecx
.Ls_j:
	cmpl	$0, %ecx
	jl	.Ls_place
	movslq	%ecx, %rax
	movq	(%rbx,%rax,8), %r8
	cmpq	%r11, %r8
	jbe	.Ls_place
	movq	%r8, 8(%rbx,%rax,8)
	decl	%ecx
	jmp	.Ls_j
.Ls_place:
	movslq	%ecx, %rax
	movq	%r11, 8(%rbx,%rax,8)
	incl	%ebp
	jmp	.Ls_i
.Ls_done:
	movl	%r13d, %edi
	shll	$3, %edi
	call	malloc@PLT
	movq	%rax, %rbx
	movl	%r13d, %edi
	shll	$3, %edi
	call	malloc@PLT
	movq	%rax, %rbp
	movl	%r13d, %edi
	shll	$2, %edi
	call	malloc@PLT
	movq	%rax, (%r15)
	movl	%r13d, (%r14)
	leaq	keys406(%rip), %r8
	xorl	%ecx, %ecx
.Lp_loop:
	cmpl	%r13d, %ecx
	jge	.Lp_done
	movslq	%ecx, %rdx
	movq	(%r8,%rdx,8), %r9
	movl	%r9d, %r10d
	movq	%r9, %r11
	shrq	$32, %r11
	notl	%r11d
	movl	%r10d, %eax
	shlq	$32, %rax
	orq	%r11, %rax
	movq	%rax, %r11
	movl	%ecx, %eax
.Lp_shift:
	cmpl	%r10d, %eax
	jle	.Lp_ins
	movslq	%eax, %rdx
	movq	-8(%rbx,%rdx,8), %r9
	movq	%r9, (%rbx,%rdx,8)
	decl	%eax
	jmp	.Lp_shift
.Lp_ins:
	movslq	%eax, %rdx
	movq	%r11, (%rbx,%rdx,8)
	incl	%ecx
	jmp	.Lp_loop
.Lp_done:
	xorl	%ecx, %ecx
	movq	(%r15), %r8
.Lp_ptr:
	cmpl	%r13d, %ecx
	jge	.Lp_ptr_done
	movslq	%ecx, %rdx
	leaq	(%rbx,%rdx,8), %rax
	movq	%rax, (%rbp,%rdx,8)
	movl	$2, (%r8,%rdx,4)
	incl	%ecx
	jmp	.Lp_ptr
.Lp_ptr_done:
	movq	%rbp, %rax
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
	.align	8
keys406:
	.zero	16040