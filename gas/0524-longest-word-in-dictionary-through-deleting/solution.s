# LeetCode 524. Longest Word in Dictionary through Deleting
# char *findLongestWord(char *s, char **dictionary, int dictionarySize)

	.text
sub524:
	xorl	%ecx, %ecx
.L524loop:
	movsbl	(%rdi,%rcx), %eax
	testl	%eax, %eax
	jz	.L524yes
.L524scan:
	movsbl	(%rsi), %edx
	testl	%edx, %edx
	jz	.L524no
	incq	%rsi
	cmpl	%eax, %edx
	jne	.L524scan
	incl	%ecx
	jmp	.L524loop
.L524yes:
	movl	$1, %eax
	ret
.L524no:
	xorl	%eax, %eax
	ret

cmp524:
.L524cp:
	movsbl	(%rdi), %eax
	movsbl	(%rsi), %edx
	cmpl	%edx, %eax
	jne	.L524diff
	testl	%eax, %eax
	jz	.L524same
	incq	%rdi
	incq	%rsi
	jmp	.L524cp
.L524diff:
	subl	%edx, %eax
	ret
.L524same:
	xorl	%eax, %eax
	ret

len524:
	xorl	%eax, %eax
.L524ll:
	cmpb	$0, (%rdi,%rax)
	je	.L524ld
	incl	%eax
	jmp	.L524ll
.L524ld:
	ret

	.globl	findLongestWord
	.type	findLongestWord, @function
findLongestWord:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp

	movq	%rdi, (%rsp)
	movq	%rsi, %r12
	movl	%edx, %r13d
	xorl	%r14d, %r14d
	xorl	%ebp, %ebp
	xorl	%ebx, %ebx
.L524outer:
	cmpl	%r13d, %ebx
	jge	.L524done
	movslq	%ebx, %rax
	movq	(%r12,%rax,8), %r15
	movq	%r15, %rdi
	movq	(%rsp), %rsi
	call	sub524
	testl	%eax, %eax
	jz	.L524next
	movq	%r15, %rdi
	call	len524
	cmpl	%ebp, %eax
	jl	.L524next
	jg	.L524take
	testq	%r14, %r14
	jz	.L524take
	movq	%r15, %rdi
	movq	%r14, %rsi
	call	cmp524
	testl	%eax, %eax
	jge	.L524next
.L524take:
	movq	%r15, %r14
	movq	%r15, %rdi
	call	len524
	movl	%eax, %ebp
.L524next:
	incl	%ebx
	jmp	.L524outer
.L524done:
	movq	%r14, %rax
	testq	%rax, %rax
	jnz	.L524ret
	leaq	empty524(%rip), %rax
.L524ret:
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findLongestWord, .-findLongestWord

	.section	.rodata
empty524:
	.asciz	""