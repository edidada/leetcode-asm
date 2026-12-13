# LeetCode 661. Image Smoother
# int **imageSmoother(int **img, int imgSize, int *imgColSize,
#                     int *returnSize, int **returnColumnSizes)
# 逐格取 3x3 邻域（越界裁剪）求和后整除个数，结果矩阵逐行 malloc。
# 栈局部：0 i, 8 j, 16 当前结果行, 24 ii 上界, 32 returnColumnSizes

	.text
	.globl	imageSmoother
imageSmoother:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$40, %rsp
	movq	%rdi, %r12
	movl	%esi, %r13d
	movq	%rcx, %rbp
	movl	(%rdx), %r14d
	movq	%r8, 32(%rsp)
	movl	$0, (%rsp)

	movl	%r13d, %edi
	shll	$3, %edi
	movl	%edi, %edi
	call	malloc@PLT
	movq	%rax, %rbx
	movl	%r13d, %edi
	shll	$2, %edi
	movl	%edi, %edi
	call	malloc@PLT
	movq	%rax, %r15
	movq	32(%rsp), %rcx
	movq	%r15, (%rcx)

.L661_iloop:
	movl	(%rsp), %eax
	cmpl	%r13d, %eax
	jge	.L661_idone
	movl	%r14d, %edi
	shll	$2, %edi
	movl	%edi, %edi
	call	malloc@PLT
	movl	(%rsp), %ecx
	movq	%rax, (%rbx,%rcx,8)
	movq	%rax, 16(%rsp)
	movl	%r14d, (%r15,%rcx,4)
	movl	$0, 8(%rsp)

.L661_jloop:
	movl	8(%rsp), %ecx
	cmpl	%r14d, %ecx
	jge	.L661_jdone
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	(%rsp), %r10d
	decl	%r10d
	jns	.L661_a
	xorl	%r10d, %r10d
.L661_a:
	movl	(%rsp), %eax
	incl	%eax
	cmpl	%r13d, %eax
	jl	.L661_b
	movl	%r13d, %eax
	decl	%eax
.L661_b:
	movl	%eax, 24(%rsp)
.L661_iiloop:
	cmpl	24(%rsp), %r10d
	jg	.L661_iidone
	movl	%ecx, %r11d
	decl	%r11d
	jns	.L661_c
	xorl	%r11d, %r11d
.L661_c:
	movl	%ecx, %eax
	incl	%eax
	cmpl	%r14d, %eax
	jl	.L661_d
	movl	%r14d, %eax
	decl	%eax
.L661_d:
.L661_jjloop:
	cmpl	%eax, %r11d
	jg	.L661_jjdone
	movq	(%r12,%r10,8), %rdx
	movl	(%rdx,%r11,4), %esi
	addl	%esi, %r8d
	incl	%r9d
	incl	%r11d
	jmp	.L661_jjloop
.L661_jjdone:
	incl	%r10d
	jmp	.L661_iiloop
.L661_iidone:
	movl	%r8d, %eax
	xorl	%edx, %edx
	divl	%r9d
	movq	16(%rsp), %rdx
	movl	%eax, (%rdx,%rcx,4)
	incl	%ecx
	movl	%ecx, 8(%rsp)
	jmp	.L661_jloop
.L661_jdone:
	incl	(%rsp)
	jmp	.L661_iloop

.L661_idone:
	movl	%r13d, %eax
	movl	%eax, (%rbp)
	movq	%rbx, %rax
	addq	$40, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret

	.section .note.GNU-stack,"",@progbits