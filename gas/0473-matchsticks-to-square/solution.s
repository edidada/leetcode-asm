# 473. Matchsticks to Square
# bool makesquare(int *matchsticks, int matchsticksSize)
# 降序排序后回溯分到四条边，等和剪枝。
	.bss
	.align 4
s473:	.space 60
sides473:	.space 16
n473:	.space 4
t473:	.space 4
	.text
	.globl	makesquare
.L473_dfs:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	movl	%edi, %r12d
	cmpl	n473(%rip), %r12d
	jne	.L473_loop
	movl	t473(%rip), %eax
	cmpl	sides473(%rip), %eax
	jne	.L473_no2
	cmpl	sides473+4(%rip), %eax
	jne	.L473_no2
	cmpl	sides473+8(%rip), %eax
	jne	.L473_no2
	cmpl	sides473+12(%rip), %eax
	jne	.L473_no2
	movl	$1, %eax
	jmp	.L473_out2
.L473_loop:
	leaq	s473(%rip), %rax
	movslq	%r12d, %rcx
	movl	(%rax,%rcx,4), %r13d
	xorl	%ebx, %ebx
.L473_bl:
	cmpl	$4, %ebx
	jge	.L473_no2
	leaq	sides473(%rip), %r8
	movl	(%r8,%rbx,4), %eax
	addl	%r13d, %eax
	cmpl	t473(%rip), %eax
	jg	.L473_bn
	testl	%ebx, %ebx
	jz	.L473_try
	movl	-4(%r8,%rbx,4), %ecx
	movl	(%r8,%rbx,4), %edx
	cmpl	%edx, %ecx
	je	.L473_bn
.L473_try:
	movl	%eax, (%r8,%rbx,4)
	leal	1(%r12), %edi
	call	.L473_dfs
	leaq	sides473(%rip), %r8
	movl	(%r8,%rbx,4), %ecx
	subl	%r13d, %ecx
	movl	%ecx, (%r8,%rbx,4)
	testl	%eax, %eax
	jne	.L473_out2
.L473_bn:
	incl	%ebx
	jmp	.L473_bl
.L473_no2:
	xorl	%eax, %eax
.L473_out2:
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
makesquare:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	subq	$16, %rsp
	movl	%esi, %r12d
	movl	%esi, n473(%rip)
	xorl	%eax, %eax
	xorl	%ecx, %ecx
.L473_sm:
	cmpl	%r12d, %ecx
	jge	.L473_smd
	movl	(%rdi,%rcx,4), %edx
	addl	%edx, %eax
	leaq	s473(%rip), %r8
	movl	%edx, (%r8,%rcx,4)
	incl	%ecx
	jmp	.L473_sm
.L473_smd:
	testl	$3, %eax
	jne	.L473_no
	sarl	$2, %eax
	movl	%eax, t473(%rip)
	xorl	%r8d, %r8d
.L473_sso:
	cmpl	%r12d, %r8d
	jge	.L473_ssd
	movl	%r8d, %r9d
	leal	1(%r8), %r10d
.L473_ssi:
	cmpl	%r12d, %r10d
	jge	.L473_sss
	leaq	s473(%rip), %rax
	movl	(%rax,%r10,4), %ecx
	movl	(%rax,%r9,4), %edx
	cmpl	%edx, %ecx
	jle	.L473_ssn
	movl	%r10d, %r9d
.L473_ssn:
	incl	%r10d
	jmp	.L473_ssi
.L473_sss:
	cmpl	%r8d, %r9d
	je	.L473_ssx
	leaq	s473(%rip), %rax
	movl	(%rax,%r8,4), %ecx
	movl	(%rax,%r9,4), %edx
	movl	%edx, (%rax,%r8,4)
	movl	%ecx, (%rax,%r9,4)
.L473_ssx:
	incl	%r8d
	jmp	.L473_sso
.L473_ssd:
	movl	$0, sides473(%rip)
	movl	$0, sides473+4(%rip)
	movl	$0, sides473+8(%rip)
	movl	$0, sides473+12(%rip)
	xorl	%edi, %edi
	call	.L473_dfs
	jmp	.L473_out
.L473_no:
	xorl	%eax, %eax
.L473_out:
	addq	$16, %rsp
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.section .note.GNU-stack,"",@progbits