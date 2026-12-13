# LeetCode 1886. Determine Whether Matrix Can Be Obtained By Rotation
# bool findRotation(int **mat, int matSize, int *matColSize,
#                   int **target, int targetSize, int *targetColSize)
# 比较当前矩阵与 target，不等则原地顺时针旋转 90 度，最多比较 4 次。

	.text
	.globl	findRotation
findRotation:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	movq	%rdi, %r12
	movl	%esi, %r13d
	movq	%rdx, %r14
	xorl	%ebp, %ebp
.L1886_try:
	movq	%r12, %rdi
	movl	%r13d, %esi
	movq	%r14, %rdx
	call	cmp1886
	testl	%eax, %eax
	jnz	.L1886_yes
	incl	%ebp
	cmpl	$4, %ebp
	jge	.L1886_no
	movq	%r12, %rdi
	movl	%r13d, %esi
	call	rot1886
	jmp	.L1886_try
.L1886_yes:
	movl	$1, %eax
	jmp	.L1886_out
.L1886_no:
	xorl	%eax, %eax
.L1886_out:
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret

# cmp1886(%rdi=mat, %esi=n, %rdx=target) -> %eax
cmp1886:
	xorl	%ecx, %ecx
.L1886c_row:
	cmpl	%esi, %ecx
	jge	.L1886c_eq
	movq	(%rdi,%rcx,8), %r8
	movq	(%rdx,%rcx,8), %r9
	xorl	%r10d, %r10d
.L1886c_col:
	cmpl	%esi, %r10d
	jge	.L1886c_next
	movl	(%r8,%r10,4), %eax
	cmpl	(%r9,%r10,4), %eax
	jne	.L1886c_ne
	incl	%r10d
	jmp	.L1886c_col
.L1886c_next:
	incl	%ecx
	jmp	.L1886c_row
.L1886c_eq:
	movl	$1, %eax
	ret
.L1886c_ne:
	xorl	%eax, %eax
	ret

# rot1886(%rdi=mat, %esi=n) 原地顺时针 90 度
rot1886:
	pushq	%rbx
	pushq	%rbp
	xorl	%ecx, %ecx
.L1886o_i:
	movl	%esi, %eax
	shrl	$1, %eax
	cmpl	%eax, %ecx
	jge	.L1886o_done
	movl	%ecx, %r8d
.L1886o_j:
	movl	%esi, %eax
	subl	$2, %eax
	subl	%ecx, %eax
	cmpl	%eax, %r8d
	jg	.L1886o_nexti
	movq	(%rdi,%rcx,8), %r9
	movl	(%r9,%r8,4), %r10d
	movl	%esi, %eax
	decl	%eax
	subl	%r8d, %eax
	movq	(%rdi,%rax,8), %r11
	movl	(%r11,%rcx,4), %edx
	movl	%edx, (%r9,%r8,4)
	movl	%esi, %eax
	decl	%eax
	subl	%ecx, %eax
	movq	(%rdi,%rax,8), %rbx
	movl	%esi, %edx
	decl	%edx
	subl	%r8d, %edx
	movl	(%rbx,%rdx,4), %ebp
	movl	%esi, %eax
	decl	%eax
	subl	%r8d, %eax
	movq	(%rdi,%rax,8), %r11
	movl	%ebp, (%r11,%rcx,4)
	movq	(%rdi,%r8,8), %rax
	movl	%esi, %edx
	decl	%edx
	subl	%ecx, %edx
	movl	(%rax,%rdx,4), %ebp
	movl	%esi, %eax
	decl	%eax
	subl	%ecx, %eax
	movq	(%rdi,%rax,8), %rbx
	movl	%esi, %edx
	decl	%edx
	subl	%r8d, %edx
	movl	%ebp, (%rbx,%rdx,4)
	movq	(%rdi,%r8,8), %rax
	movl	%esi, %edx
	decl	%edx
	subl	%ecx, %edx
	movl	%r10d, (%rax,%rdx,4)
	incl	%r8d
	jmp	.L1886o_j
.L1886o_nexti:
	incl	%ecx
	jmp	.L1886o_i
.L1886o_done:
	popq	%rbp
	popq	%rbx
	ret

	.section .note.GNU-stack,"",@progbits