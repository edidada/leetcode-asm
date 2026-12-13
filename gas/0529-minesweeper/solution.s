# 529. Minesweeper
# char **updateBoard(char **board, int boardSize, int *boardColSize,
#                    int *click, int clickSize, int *returnSize, int **returnColumnSizes)
	.bss
	.align 8
p529_board:	.space 8
p529_bs:	.space 4
	.align 8
p529_cols:	.space 8
	.text
	.globl	updateBoard
.L529_dfs:
	pushq	%rbp
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$24, %rsp
	movl	%edi, %r15d
	movl	%esi, %ebx
	movq	p529_board(%rip), %r12
	movl	p529_bs(%rip), %r13d
	movq	p529_cols(%rip), %r14
	movl	%r15d, %eax
	movq	(%r12,%rax,8), %rdi
	cmpb	$69, (%rdi,%rbx)
	jne	.L529_out
	xorl	%r8d, %r8d
	movl	$-1, (%rsp)
.L529_dr:
	cmpl	$1, (%rsp)
	jg	.L529_cdone
	movl	$-1, 4(%rsp)
.L529_dc:
	cmpl	$1, 4(%rsp)
	jg	.L529_dn
	movl	(%rsp), %r9d
	movl	4(%rsp), %r10d
	testl	%r9d, %r9d
	jne	.L529_chk
	testl	%r10d, %r10d
	je	.L529_cn
.L529_chk:
	leal	(%r15,%r9), %eax
	testl	%eax, %eax
	js	.L529_cn
	cmpl	%r13d, %eax
	jge	.L529_cn
	leal	(%rbx,%r10), %ecx
	testl	%ecx, %ecx
	js	.L529_cn
	movl	(%r14,%rax,4), %edx
	cmpl	%edx, %ecx
	jge	.L529_cn
	movq	(%r12,%rax,8), %rdi
	cmpb	$77, (%rdi,%rcx)
	jne	.L529_cn
	incl	%r8d
.L529_cn:
	incl	4(%rsp)
	jmp	.L529_dc
.L529_dn:
	incl	(%rsp)
	jmp	.L529_dr
.L529_cdone:
	movl	%r15d, %eax
	movq	(%r12,%rax,8), %rdi
	testl	%r8d, %r8d
	je	.L529_blank
	addl	$48, %r8d
	movb	%r8b, (%rdi,%rbx)
	jmp	.L529_out
.L529_blank:
	movb	$66, (%rdi,%rbx)
	movl	$-1, (%rsp)
.L529_er:
	cmpl	$1, (%rsp)
	jg	.L529_out
	movl	$-1, 4(%rsp)
.L529_ec:
	cmpl	$1, 4(%rsp)
	jg	.L529_en
	movl	(%rsp), %r9d
	movl	4(%rsp), %r10d
	testl	%r9d, %r9d
	jne	.L529_echk
	testl	%r10d, %r10d
	je	.L529_ecn
.L529_echk:
	leal	(%r15,%r9), %edi
	testl	%edi, %edi
	js	.L529_ecn
	cmpl	%r13d, %edi
	jge	.L529_ecn
	leal	(%rbx,%r10), %esi
	testl	%esi, %esi
	js	.L529_ecn
	movl	(%r14,%rdi,4), %eax
	cmpl	%eax, %esi
	jge	.L529_ecn
	call	.L529_dfs
.L529_ecn:
	incl	4(%rsp)
	jmp	.L529_ec
.L529_en:
	incl	(%rsp)
	jmp	.L529_er
.L529_out:
	addq	$24, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	popq	%rbp
	ret
updateBoard:
	movq	8(%rsp), %rax
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$24, %rsp
	movq	%rdi, p529_board(%rip)
	movl	%esi, p529_bs(%rip)
	movq	%rdx, p529_cols(%rip)
	movq	%r9, (%rsp)
	movq	%rax, 8(%rsp)
	movl	(%rcx), %r15d
	movl	4(%rcx), %ebx
	movl	%r15d, %eax
	movq	(%rdi,%rax,8), %rdi
	cmpb	$77, (%rdi,%rbx)
	jne	.L529_rec
	movb	$88, (%rdi,%rbx)
	jmp	.L529_fin
.L529_rec:
	movl	%r15d, %edi
	movl	%ebx, %esi
	call	.L529_dfs
.L529_fin:
	movq	p529_board(%rip), %rax
	movq	(%rsp), %rcx
	movl	p529_bs(%rip), %edx
	movl	%edx, (%rcx)
	movq	8(%rsp), %rcx
	movq	p529_cols(%rip), %rdx
	movq	%rdx, (%rcx)
	addq	$24, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	popq	%rbp
	ret
	.section .note.GNU-stack,"",@progbits