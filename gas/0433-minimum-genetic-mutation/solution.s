# 433. Minimum Genetic Mutation
# int minMutation(char *startGene, char *endGene, char **bank, int bankSize)
# 起点 + bank 建图，边为汉明距离 1，BFS 求最短路。
	.text
	.globl	minMutation
	.type	minMutation, @function
.L433_streq8:
	xorl	%ecx, %ecx
.L433_sq:
	cmpl	$8, %ecx
	jge	.L433_seq_done
	movb	(%rdi,%rcx), %al
	cmpb	(%rsi,%rcx), %al
	jne	.L433_ne
	incl	%ecx
	jmp	.L433_sq
.L433_seq_done:
	movl	$1, %eax
	ret
.L433_ne:
	xorl	%eax, %eax
	ret
.L433_ham1:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
.L433_hl:
	cmpl	$8, %ecx
	jge	.L433_hd
	movb	(%rdi,%rcx), %dl
	cmpb	(%rsi,%rcx), %dl
	je	.L433_hs
	incl	%eax
.L433_hs:
	incl	%ecx
	jmp	.L433_hl
.L433_hd:
	cmpl	$1, %eax
	sete	%al
	movzbl	%al, %eax
	ret
minMutation:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$16, %rsp
	movq	%rsi, %r12
	movl	%ecx, %r15d
	movq	%rdx, %r10
	leaq	genes433(%rip), %rbx
	movq	%rdi, (%rbx)
	xorl	%eax, %eax
.L433_build:
	cmpl	%r15d, %eax
	jge	.L433_built
	movq	(%r10,%rax,8), %rdx
	movq	%rdx, 8(%rbx,%rax,8)
	incl	%eax
	jmp	.L433_build
.L433_built:
	incl	%r15d
	leaq	dist433(%rip), %r13
	leaq	queue433(%rip), %r14
	xorl	%eax, %eax
.L433_init:
	cmpl	%r15d, %eax
	jge	.L433_initdone
	movl	$-1, (%r13,%rax,4)
	incl	%eax
	jmp	.L433_init
.L433_initdone:
	movl	$0, (%r13)
	movl	$0, (%r14)
	movq	(%rbx), %rdi
	movq	%r12, %rsi
	call	.L433_streq8
	testl	%eax, %eax
	jz	.L433_bfs
	xorl	%eax, %eax
	jmp	.L433_done
.L433_bfs:
	xorl	%ebp, %ebp
	movl	$1, (%rsp)
.L433_loop:
	movl	(%rsp), %eax
	cmpl	%eax, %ebp
	jge	.L433_fail
	movl	(%r14,%rbp,4), %eax
	incl	%ebp
	movl	%eax, %r11d
	movl	(%r13,%r11,4), %r8d
	testl	%r11d, %r11d
	jz	.L433_scan
	movq	(%rbx,%r11,8), %rdi
	movq	%r12, %rsi
	call	.L433_streq8
	testl	%eax, %eax
	jnz	.L433_found
.L433_scan:
	xorl	%r9d, %r9d
.L433_u:
	cmpl	%r15d, %r9d
	jge	.L433_loop
	cmpl	$-1, (%r13,%r9,4)
	jne	.L433_nextu
	movq	(%rbx,%r11,8), %rdi
	movq	(%rbx,%r9,8), %rsi
	call	.L433_ham1
	testl	%eax, %eax
	jz	.L433_nextu
	leal	1(%r8), %eax
	movl	%eax, (%r13,%r9,4)
	movl	(%rsp), %ecx
	movl	%r9d, (%r14,%rcx,4)
	incl	%ecx
	movl	%ecx, (%rsp)
.L433_nextu:
	incl	%r9d
	jmp	.L433_u
.L433_found:
	movl	%r8d, %eax
	jmp	.L433_done
.L433_fail:
	movl	$-1, %eax
.L433_done:
	addq	$16, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	minMutation, .-minMutation
	.bss
	.align 8
genes433:
	.space	256
	.align 4
dist433:
	.space	128
queue433:
	.space	128
	.section .note.GNU-stack,"",@progbits