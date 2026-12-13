# 554. Brick Wall
# int leastBricks(int **wall, int wallSize, int *wallColSize)
# 收集每行除末尾外的前缀和，排序后找最长相同段，answer = 行数 - 最长段。
	.bss
	.align 16
buf554:	.space 80000
	.text
	.globl	leastBricks
.L554_cmp:
	movl	(%rdi), %eax
	movl	(%rsi), %edx
	subl	%edx, %eax
	ret
leastBricks:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$16, %rsp
	movl	%esi, %r12d
	movq	%rdi, %r13
	movq	%rdx, %r14
	xorl	%r15d, %r15d
	xorl	%ebx, %ebx
.L554_row:
	cmpl	%r12d, %ebx
	jge	.L554_rowsd
	movslq	%ebx, %rax
	movq	(%r13,%rax,8), %r10
	movl	(%r14,%rax,4), %r11d
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
.L554_col:
	movl	%r11d, %eax
	subl	$1, %eax
	cmpl	%eax, %ecx
	jge	.L554_nextrow
	movslq	%ecx, %rax
	addl	(%r10,%rax,4), %r8d
	leaq	buf554(%rip), %rdx
	movslq	%r15d, %rax
	movl	%r8d, (%rdx,%rax,4)
	incl	%r15d
	incl	%ecx
	jmp	.L554_col
.L554_nextrow:
	incl	%ebx
	jmp	.L554_row
.L554_rowsd:
	testl	%r15d, %r15d
	je	.L554_all
	leaq	buf554(%rip), %rdi
	movslq	%r15d, %rsi
	movl	$4, %edx
	leaq	.L554_cmp(%rip), %rcx
	call	qsort@PLT
	leaq	buf554(%rip), %rdi
	movl	$1, %r8d
	movl	$1, %r9d
	movl	$1, %ecx
.L554_scan:
	cmpl	%r15d, %r9d
	jge	.L554_scand
	movslq	%r9d, %rax
	movl	-4(%rdi,%rax,4), %edx
	cmpl	%edx, (%rdi,%rax,4)
	jne	.L554_reset
	incl	%ecx
	jmp	.L554_chk
.L554_reset:
	movl	$1, %ecx
.L554_chk:
	cmpl	%r8d, %ecx
	jle	.L554_nx
	movl	%ecx, %r8d
.L554_nx:
	incl	%r9d
	jmp	.L554_scan
.L554_scand:
	movl	%r12d, %eax
	subl	%r8d, %eax
	jmp	.L554_out
.L554_all:
	movl	%r12d, %eax
.L554_out:
	addq	$16, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.section .note.GNU-stack,"",@progbits