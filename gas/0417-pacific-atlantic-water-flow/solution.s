# LeetCode 417. Pacific Atlantic Water Flow
# int **pacificAtlantic(int **heights, int n, int *colSize, int *returnSize, int **returnColumnSizes)
# 多源 DFS：上/左边界泛洪太平洋，下/右边界泛洪大西洋，最后取交集。
# 静态上限 200x200。

	.text
	.globl	pacificAtlantic
pacificAtlantic:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp
	movq	%rdi, hv417(%rip)
	movl	%esi, rows417(%rip)
	movl	(%rdx), %eax
	movl	%eax, cols417(%rip)
	movq	%rcx, rs417(%rip)
	movq	%r8, rcs417(%rip)
	leaq	pac417(%rip), %rdi
	xorl	%eax, %eax
	movl	$40000, %ecx
	rep stosb
	leaq	atl417(%rip), %rdi
	xorl	%eax, %eax
	movl	$40000, %ecx
	rep stosb
	leaq	pac417(%rip), %rbx
	leaq	stack417(%rip), %r12
	movl	$0, sp417(%rip)
	xorl	%r8d, %r8d
	movl	cols417(%rip), %r9d
.L417_pt:
	cmpl	%r9d, %r8d
	jge	.L417_pl
	movl	%r8d, %eax
	cmpb	$0, (%rbx,%rax)
	jne	.L417_pt_next
	movb	$1, (%rbx,%rax)
	movl	sp417(%rip), %edx
	movl	%eax, (%r12,%rdx,4)
	incl	%edx
	movl	%edx, sp417(%rip)
.L417_pt_next:
	incl	%r8d
	jmp	.L417_pt
.L417_pl:
	xorl	%r8d, %r8d
.L417_ploop:
	cmpl	rows417(%rip), %r8d
	jge	.L417_prun
	movl	%r8d, %eax
	imull	cols417(%rip), %eax
	cmpb	$0, (%rbx,%rax)
	jne	.L417_pl_next
	movb	$1, (%rbx,%rax)
	movl	sp417(%rip), %edx
	movl	%eax, (%r12,%rdx,4)
	incl	%edx
	movl	%edx, sp417(%rip)
.L417_pl_next:
	incl	%r8d
	jmp	.L417_ploop
.L417_prun:
	leaq	pac417(%rip), %rdi
	call	pa_run417
	leaq	atl417(%rip), %rbx
	movl	$0, sp417(%rip)
	movl	rows417(%rip), %r9d
	decl	%r9d
	imull	cols417(%rip), %r9d
	xorl	%r8d, %r8d
.L417_atb:
	cmpl	cols417(%rip), %r8d
	jge	.L417_atr
	leal	(%r9,%r8), %eax
	cmpb	$0, (%rbx,%rax)
	jne	.L417_atb_next
	movb	$1, (%rbx,%rax)
	movl	sp417(%rip), %edx
	movl	%eax, (%r12,%rdx,4)
	incl	%edx
	movl	%edx, sp417(%rip)
.L417_atb_next:
	incl	%r8d
	jmp	.L417_atb
.L417_atr:
	xorl	%r8d, %r8d
.L417_atc:
	cmpl	rows417(%rip), %r8d
	jge	.L417_arun
	movl	%r8d, %eax
	incl	%eax
	imull	cols417(%rip), %eax
	decl	%eax
	cmpb	$0, (%rbx,%rax)
	jne	.L417_atc_next
	movb	$1, (%rbx,%rax)
	movl	sp417(%rip), %edx
	movl	%eax, (%r12,%rdx,4)
	incl	%edx
	movl	%edx, sp417(%rip)
.L417_atc_next:
	incl	%r8d
	jmp	.L417_atc
.L417_arun:
	leaq	atl417(%rip), %rdi
	call	pa_run417
	movl	rows417(%rip), %eax
	imull	cols417(%rip), %eax
	movl	%eax, total417(%rip)
	xorl	%r11d, %r11d
	xorl	%ecx, %ecx
.L417_cnt:
	cmpl	total417(%rip), %ecx
	jge	.L417_cnt_done
	leaq	pac417(%rip), %rdx
	cmpb	$0, (%rdx,%rcx)
	je	.L417_cnt_next
	leaq	atl417(%rip), %rdx
	cmpb	$0, (%rdx,%rcx)
	je	.L417_cnt_next
	incl	%r11d
.L417_cnt_next:
	incl	%ecx
	jmp	.L417_cnt
.L417_cnt_done:
	movq	rs417(%rip), %rcx
	movl	%r11d, (%rcx)
	movl	%r11d, cnt417(%rip)
	movl	%r11d, %edi
	shll	$3, %edi
	movl	%edi, %edi
	call	malloc@PLT
	movq	%rax, res417(%rip)
	movl	cnt417(%rip), %edi
	shll	$2, %edi
	movl	%edi, %edi
	call	malloc@PLT
	movq	%rax, colres417(%rip)
	xorl	%ecx, %ecx
	xorl	%r8d, %r8d
.L417_fill:
	cmpl	total417(%rip), %ecx
	jge	.L417_fill_done
	leaq	pac417(%rip), %rdx
	cmpb	$0, (%rdx,%rcx)
	je	.L417_fill_next
	leaq	atl417(%rip), %rdx
	cmpb	$0, (%rdx,%rcx)
	je	.L417_fill_next
	movl	%ecx, %eax
	xorl	%edx, %edx
	divl	cols417(%rip)
	movl	%eax, tmpr417(%rip)
	movl	%edx, tmpc417(%rip)
	movl	$8, %edi
	pushq	%rcx
	pushq	%r8
	call	malloc@PLT
	popq	%r8
	popq	%rcx
	movq	res417(%rip), %rdx
	movq	%rax, (%rdx,%r8,8)
	movl	tmpr417(%rip), %edx
	movl	%edx, (%rax)
	movl	tmpc417(%rip), %edx
	movl	%edx, 4(%rax)
	movq	colres417(%rip), %rdx
	movl	$2, (%rdx,%r8,4)
	incl	%r8d
.L417_fill_next:
	incl	%ecx
	jmp	.L417_fill
.L417_fill_done:
	movq	colres417(%rip), %rdx
	movq	rcs417(%rip), %rcx
	movq	%rdx, (%rcx)
	movq	res417(%rip), %rax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret

# %rdi = mark 数组：消费静态栈
pa_run417:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp
	movq	%rdi, %r14
	leaq	stack417(%rip), %r15
.L417_loop:
	movl	sp417(%rip), %eax
	testl	%eax, %eax
	jz	.L417_out
	decl	%eax
	movl	%eax, sp417(%rip)
	movl	(%r15,%rax,4), %ecx
	movl	%ecx, %eax
	xorl	%edx, %edx
	divl	cols417(%rip)
	movl	%eax, %r8d
	movl	%edx, %r9d
	movq	hv417(%rip), %rax
	movq	(%rax,%r8,8), %rax
	movl	(%rax,%r9,4), %r12d
	testl	%r8d, %r8d
	jz	.L417_down
	movl	%r8d, %eax
	decl	%eax
	imull	cols417(%rip), %eax
	addl	%r9d, %eax
	call	try_push417
.L417_down:
	movl	%r8d, %eax
	incl	%eax
	cmpl	rows417(%rip), %eax
	jge	.L417_left
	imull	cols417(%rip), %eax
	addl	%r9d, %eax
	call	try_push417
.L417_left:
	testl	%r9d, %r9d
	jz	.L417_right
	movl	%r8d, %eax
	imull	cols417(%rip), %eax
	addl	%r9d, %eax
	decl	%eax
	call	try_push417
.L417_right:
	movl	%r9d, %eax
	incl	%eax
	cmpl	cols417(%rip), %eax
	jge	.L417_loop
	movl	%r8d, %eax
	imull	cols417(%rip), %eax
	addl	%r9d, %eax
	incl	%eax
	call	try_push417
	jmp	.L417_loop
.L417_out:
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret

# %eax = 目标索引, %r12d = 当前高度, %r14/%r15 为标记与栈, %r8/%r9 保持
try_push417:
	cmpb	$0, (%r14,%rax)
	jne	.L417_tp_ret
	movl	%eax, %ecx
	xorl	%edx, %edx
	divl	cols417(%rip)
	movq	hv417(%rip), %rsi
	movq	(%rsi,%rax,8), %rsi
	movl	(%rsi,%rdx,4), %edi
	cmpl	%r12d, %edi
	jb	.L417_tp_ret
	movb	$1, (%r14,%rcx)
	movl	sp417(%rip), %edx
	movl	%ecx, (%r15,%rdx,4)
	incl	%edx
	movl	%edx, sp417(%rip)
.L417_tp_ret:
	ret

	.bss
pac417:		.zero 40000
atl417:		.zero 40000
	.align 4
stack417:	.zero 160000
	.align 8
hv417:		.zero 8
rs417:		.zero 8
rcs417:		.zero 8
res417:		.zero 8
colres417:	.zero 8
	.align 4
rows417:	.zero 4
cols417:	.zero 4
sp417:		.zero 4
cnt417:		.zero 4
total417:	.zero 4
tmpr417:	.zero 4
tmpc417:	.zero 4

	.section .note.GNU-stack,"",@progbits
