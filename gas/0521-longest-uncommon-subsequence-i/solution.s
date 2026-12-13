# LeetCode 521. Longest Uncommon Subsequence I
# int findLUSlength(char *a, char *b)

	.text
	.globl	findLUSlength
	.type	findLUSlength, @function
findLUSlength:
	pushq	%rbx
	movq	%rsi, %rbx
	xorl	%ecx, %ecx
.L521cmp:
	movsbl	(%rdi,%rcx), %eax
	movsbl	(%rbx,%rcx), %edx
	cmpl	%edx, %eax
	jne	.L521diff
	testl	%eax, %eax
	jz	.L521same
	incl	%ecx
	jmp	.L521cmp
.L521diff:
	xorl	%ecx, %ecx
.L521la:
	cmpb	$0, (%rdi,%rcx)
	je	.L521lad
	incl	%ecx
	jmp	.L521la
.L521lad:
	xorl	%edx, %edx
.L521lb:
	cmpb	$0, (%rbx,%rdx)
	je	.L521lbd
	incl	%edx
	jmp	.L521lb
.L521lbd:
	movl	%ecx, %eax
	cmpl	%edx, %eax
	jge	.L521ret
	movl	%edx, %eax
.L521ret:
	popq	%rbx
	ret
.L521same:
	movl	$-1, %eax
	popq	%rbx
	ret
	.size	findLUSlength, .-findLUSlength