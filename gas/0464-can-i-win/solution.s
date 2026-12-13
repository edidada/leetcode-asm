# 464. Can I Win
# int canIWin(int maxChoosableInteger, int desiredTotal)
	.text
	.globl	canIWin
	.type	canIWin, @function
.L464_dfs:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movl	%edi, %ebx
	movl	%esi, %r12d
	movl	%edx, %r13d
	leaq	memo464(%rip), %rax
	movsbl	(%rax,%rbx), %eax
	cmpl	$-1, %eax
	jne	.L464_ep
	xorl	%r14d, %r14d
	xorl	%r15d, %r15d
.L464_loop:
	cmpl	%r13d, %r15d
	jge	.L464_store
	btl	%r15d, %ebx
	jc	.L464_next
	leal	1(%r15), %eax
	cmpl	%r12d, %eax
	jge	.L464_win
	movl	%ebx, %edi
	movl	%r15d, %ecx
	movl	$1, %edx
	shll	%cl, %edx
	orl	%edx, %edi
	movl	%r12d, %esi
	leal	1(%r15), %eax
	subl	%eax, %esi
	movl	%r13d, %edx
	call	.L464_dfs
	testl	%eax, %eax
	jnz	.L464_next
.L464_win:
	movl	$1, %r14d
	jmp	.L464_store
.L464_next:
	incl	%r15d
	jmp	.L464_loop
.L464_store:
	leaq	memo464(%rip), %rax
	movb	%r14b, (%rax,%rbx)
	movl	%r14d, %eax
.L464_ep:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
canIWin:
	cmpl	$0, %esi
	jle	.L464_yes
	movl	%edi, %eax
	leal	1(%rdi), %ecx
	imull	%ecx, %eax
	sarl	$1, %eax
	cmpl	%esi, %eax
	jl	.L464_no
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	movl	%edi, %r14d
	movl	%esi, %r13d
	movl	%r14d, %ecx
	movl	$1, %eax
	shll	%cl, %eax
	movl	%eax, %ecx
	leaq	memo464(%rip), %rdi
	movb	$0xff, %al
	rep stosb
	xorl	%edi, %edi
	movl	%r13d, %esi
	movl	%r14d, %edx
	call	.L464_dfs
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
.L464_yes:
	movl	$1, %eax
	ret
.L464_no:
	xorl	%eax, %eax
	ret
	.size	canIWin, .-canIWin
	.bss
	.align 32
memo464:
	.space	1048576
	.section .note.GNU-stack,"",@progbits