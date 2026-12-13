# 131. Palindrome Partitioning
# char ***partition(char *s, int *returnSize, int **returnColumnSizes)
# 回溯枚举切分点，静态区保存行指针与字符串。
	.bss
	.align 8
p131_rows:	.space 262144
p131_cols:	.space 131072
p131_ptrs:	.space 4194304
p131_strs:	.space 8912896
p131_s:	.space 8
p131_n:	.space 4
p131_cnt:	.space 4
p131_depth:	.space 4
p131_st:	.space 64
p131_ln:	.space 64
	.text
	.globl	partition
.L131_ispal:                     # rdi=start, esi=len -> eax
	movq	p131_s(%rip), %r8
	movslq	%edi, %rdi
	addq	%rdi, %r8
	xorl	%ecx, %ecx
	leal	-1(%rsi), %edx
.L131_il:
	cmpl	%edx, %ecx
	jge	.L131_iy
	movslq	%ecx, %rax
	movb	(%r8,%rax), %al
	movslq	%edx, %r9
	cmpb	(%r8,%r9), %al
	jne	.L131_in
	incl	%ecx
	decl	%edx
	jmp	.L131_il
.L131_iy:
	movl	$1, %eax
	ret
.L131_in:
	xorl	%eax, %eax
	ret
.L131_dfs:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	subq	$8, %rsp
	movl	%edi, %r12d
	cmpl	p131_n(%rip), %r12d
	jne	.L131_loop
	movl	p131_cnt(%rip), %ecx
	movl	p131_depth(%rip), %edx
	leaq	p131_cols(%rip), %rax
	movl	%edx, (%rax,%rcx,4)
	movslq	%ecx, %r13
	shlq	$4, %r13
	leaq	p131_ptrs(%rip), %rbx
	leaq	(%rbx,%r13,8), %rbx
	leaq	p131_rows(%rip), %rax
	movq	%rbx, (%rax,%rcx,8)
	movl	%ecx, %eax
	imull	$272, %eax
	movslq	%eax, %rax
	leaq	p131_strs(%rip), %r9
	addq	%rax, %r9
	xorl	%r10d, %r10d
.L131_ec:
	cmpl	%edx, %r10d
	jge	.L131_ed
	movslq	%r10d, %rax
	leaq	p131_ln(%rip), %rcx
	movl	(%rcx,%rax,4), %r11d
	leaq	p131_st(%rip), %rcx
	movl	(%rcx,%rax,4), %esi
	movq	p131_s(%rip), %rdi
	movslq	%esi, %rsi
	addq	%rsi, %rdi
	movq	%r9, (%rbx,%rax,8)
	xorl	%eax, %eax
.L131_cp:
	cmpl	%r11d, %eax
	jge	.L131_cpd
	movslq	%eax, %rsi
	movb	(%rdi,%rsi), %cl
	movb	%cl, (%r9,%rsi)
	incl	%eax
	jmp	.L131_cp
.L131_cpd:
	movslq	%eax, %rsi
	movb	$0, (%r9,%rsi)
	leaq	1(%r9,%rsi), %r9
	incl	%r10d
	jmp	.L131_ec
.L131_ed:
	incl	p131_cnt(%rip)
	jmp	.L131_ret
.L131_loop:
	movl	$1, %ebx
.L131_lp:
	movl	p131_n(%rip), %eax
	subl	%r12d, %eax
	cmpl	%eax, %ebx
	jg	.L131_ret
	movl	%r12d, %edi
	movl	%ebx, %esi
	call	.L131_ispal
	testl	%eax, %eax
	jz	.L131_next
	movl	p131_depth(%rip), %ecx
	movslq	%ecx, %rcx
	leaq	p131_st(%rip), %rax
	movl	%r12d, (%rax,%rcx,4)
	leaq	p131_ln(%rip), %rax
	movl	%ebx, (%rax,%rcx,4)
	incl	p131_depth(%rip)
	leal	(%r12,%rbx), %edi
	call	.L131_dfs
	decl	p131_depth(%rip)
.L131_next:
	incl	%ebx
	jmp	.L131_lp
.L131_ret:
	addq	$8, %rsp
	popq	%r13
	popq	%r12
	popq	%rbx
	popq	%rbp
	ret
partition:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	subq	$16, %rsp
	movq	%rdi, p131_s(%rip)
	movq	%rsi, %r12
	movq	%rdx, %r13
	xorl	%eax, %eax
.L131_sl:
	cmpb	$0, (%rdi,%rax)
	je	.L131_sd
	incl	%eax
	jmp	.L131_sl
.L131_sd:
	movl	%eax, p131_n(%rip)
	movl	$0, p131_cnt(%rip)
	movl	$0, p131_depth(%rip)
	xorl	%edi, %edi
	call	.L131_dfs
	movl	p131_cnt(%rip), %eax
	movl	%eax, (%r12)
	leaq	p131_cols(%rip), %rax
	movq	%rax, (%r13)
	leaq	p131_rows(%rip), %rax
	addq	$16, %rsp
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.section .note.GNU-stack,"",@progbits