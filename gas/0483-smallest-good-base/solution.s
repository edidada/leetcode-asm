# 483. Smallest Good Base
# char *smallestGoodBase(char *n)
# n = 1 + b + ... + b^(k-1)，k 从 62 递减二分 b，找到即最小底数；否则 n-1。
	.bss
buf483:	.space 64
	.text
	.globl	smallestGoodBase
.L483_ck:                        # rdi=b, esi=k, rdx=n -> eax(-1/0/1)
	movq	%rdx, %r10
	movq	$1, %r8
	movq	$1, %r9
	movl	$1, %ecx
.L483_cl:
	cmpl	%esi, %ecx
	jge	.L483_cd
	movq	%r8, %rax
	mulq	%rdi
	testq	%rdx, %rdx
	jne	.L483_cg
	movq	%rax, %r8
	addq	%r8, %r9
	jc	.L483_cg
	cmpq	%r10, %r9
	ja	.L483_cg
	incl	%ecx
	jmp	.L483_cl
.L483_cd:
	xorl	%eax, %eax
	cmpq	%r10, %r9
	je	.L483_ce
	movl	$-1, %eax
.L483_ce:
	ret
.L483_cg:
	movl	$1, %eax
	ret
.L483_itoa:                      # rdi=val -> rax=string
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	subq	$16, %rsp
	movq	%rdi, %r12
	leaq	buf483+63(%rip), %rbx
	movb	$0, (%rbx)
	movq	$10, %r13
	movq	%r12, %rax
	testq	%rax, %rax
	jne	.L483_il
	decq	%rbx
	movb	$48, (%rbx)
	jmp	.L483_icp
.L483_il:
	xorq	%rdx, %rdx
	divq	%r13
	addl	$48, %edx
	decq	%rbx
	movb	%dl, (%rbx)
	testq	%rax, %rax
	jne	.L483_il
.L483_icp:
	xorq	%rax, %rax
.L483_sl2:
	cmpb	$0, (%rbx,%rax)
	je	.L483_sld2
	incq	%rax
	jmp	.L483_sl2
.L483_sld2:
	movq	%rax, (%rsp)
	leaq	1(%rax), %rdi
	call	malloc@PLT
	movq	%rax, 8(%rsp)
	movq	%rax, %rdi
	movq	%rbx, %rsi
	movq	(%rsp), %rcx
	incq	%rcx
	rep movsb
	movq	8(%rsp), %rax
	addq	$16, %rsp
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
smallestGoodBase:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$16, %rsp
	movq	%rdi, %r12
	xorq	%r15, %r15
.L483_p:
	movzbl	(%r12), %eax
	testb	%al, %al
	je	.L483_pd
	imulq	$10, %r15, %r15
	subl	$48, %eax
	addq	%rax, %r15
	incq	%r12
	jmp	.L483_p
.L483_pd:
	movl	$62, %r12d
.L483_k:
	cmpl	$3, %r12d
	jl	.L483_fb
	movq	$2, %r13
	movq	%r15, %r14
	decq	%r14
.L483_bs:
	cmpq	%r14, %r13
	jg	.L483_kn
	leaq	(%r13,%r14), %rbx
	shrq	$1, %rbx
	movq	%rbx, %rdi
	movl	%r12d, %esi
	movq	%r15, %rdx
	call	.L483_ck
	testl	%eax, %eax
	js	.L483_less
	jg	.L483_more
	movq	%rbx, %rdi
	call	.L483_itoa
	jmp	.L483_out
.L483_less:
	leaq	1(%rbx), %r13
	jmp	.L483_bs
.L483_more:
	leaq	-1(%rbx), %r14
	jmp	.L483_bs
.L483_kn:
	decl	%r12d
	jmp	.L483_k
.L483_fb:
	movq	%r15, %rdi
	decq	%rdi
	call	.L483_itoa
.L483_out:
	addq	$16, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.section .note.GNU-stack,"",@progbits