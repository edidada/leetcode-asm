# LeetCode 522. Longest Uncommon Subsequence II
# int findLUSlengthII(char **strs, int strsSize)

	.text
isSub522:
	xorl	%ecx, %ecx
.L522loop:
	movsbl	(%rdi,%rcx), %eax
	testl	%eax, %eax
	jz	.L522yes
.L522scan:
	movsbl	(%rsi), %edx
	testl	%edx, %edx
	jz	.L522no
	incq	%rsi
	cmpl	%eax, %edx
	jne	.L522scan
	incl	%ecx
	jmp	.L522loop
.L522yes:
	movl	$1, %eax
	ret
.L522no:
	xorl	%eax, %eax
	ret

	.globl	findLUSlengthII
	.type	findLUSlengthII, @function
findLUSlengthII:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movq	%rdi, %r12
	movl	%esi, %r13d
	xorl	%r14d, %r14d
	xorl	%ebx, %ebx
.L522outer:
	cmpl	%r13d, %ebx
	jge	.L522done
	xorl	%ebp, %ebp
	xorl	%r15d, %r15d
.L522inner:
	cmpl	%r13d, %r15d
	jge	.L522innerd
	cmpl	%ebx, %r15d
	je	.L522nxt
	movslq	%ebx, %rax
	movq	(%r12,%rax,8), %rdi
	movslq	%r15d, %rax
	movq	(%r12,%rax,8), %rsi
	call	isSub522
	testl	%eax, %eax
	jz	.L522nxt
	movl	$1, %ebp
.L522nxt:
	incl	%r15d
	jmp	.L522inner
.L522innerd:
	testl	%ebp, %ebp
	jnz	.L522nextout
	movslq	%ebx, %rax
	movq	(%r12,%rax,8), %rdx
	xorl	%ecx, %ecx
.L522len:
	cmpb	$0, (%rdx,%rcx)
	je	.L522lend
	incl	%ecx
	jmp	.L522len
.L522lend:
	cmpl	%r14d, %ecx
	jle	.L522nextout
	movl	%ecx, %r14d
.L522nextout:
	incl	%ebx
	jmp	.L522outer
.L522done:
	cmpl	$0, %r14d
	jne	.L522ret
	movl	$-1, %r14d
.L522ret:
	movl	%r14d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findLUSlengthII, .-findLUSlengthII