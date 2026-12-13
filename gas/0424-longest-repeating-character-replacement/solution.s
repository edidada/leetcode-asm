# LeetCode 424. Longest Repeating Character Replacement
# int characterReplacement(char *s, int k)

	.text
	.globl	characterReplacement
	.type	characterReplacement, @function
characterReplacement:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movq	%rdi, %r12
	movl	%esi, %r13d

	leaq	cnt424(%rip), %rdi
	xorl	%ecx, %ecx
.L424z:
	cmpl	$26, %ecx
	jge	.L424zd
	movl	$0, (%rdi,%rcx,4)
	incl	%ecx
	jmp	.L424z
.L424zd:
	xorl	%ebx, %ebx
	xorl	%ebp, %ebp
	xorl	%r14d, %r14d
	xorl	%r15d, %r15d
.L424lp:
	movsbl	(%r12,%r15), %eax
	testl	%eax, %eax
	jz	.L424done
	subl	$65, %eax
	movslq	%eax, %rax
	incl	(%rdi,%rax,4)
	movl	(%rdi,%rax,4), %edx
	cmpl	%ebp, %edx
	jle	.L424sh
	movl	%edx, %ebp
.L424sh:
	movl	%r15d, %eax
	subl	%ebx, %eax
	incl	%eax
	subl	%ebp, %eax
	cmpl	%r13d, %eax
	jle	.L424gr
	movsbl	(%r12,%rbx), %eax
	subl	$65, %eax
	movslq	%eax, %rax
	decl	(%rdi,%rax,4)
	incl	%ebx
	jmp	.L424sh
.L424gr:
	movl	%r15d, %eax
	subl	%ebx, %eax
	incl	%eax
	cmpl	%r14d, %eax
	jle	.L424nx
	movl	%eax, %r14d
.L424nx:
	incl	%r15d
	jmp	.L424lp
.L424done:
	movl	%r14d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	characterReplacement, .-characterReplacement

	.bss
	.align	4
cnt424:
	.zero	104