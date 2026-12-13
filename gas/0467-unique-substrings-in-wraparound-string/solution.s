# LeetCode 467. Unique Substrings in Wraparound String
# int findSubstringInWraproundString(char *p)

	.text
	.globl	findSubstringInWraproundString
	.type	findSubstringInWraproundString, @function
findSubstringInWraproundString:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movq	%rdi, %r12
	leaq	dp467(%rip), %r13
	xorl	%ecx, %ecx
.L467z:
	cmpl	$26, %ecx
	jge	.L467zd
	movl	$0, (%r13,%rcx,4)
	incl	%ecx
	jmp	.L467z
.L467zd:
	xorl	%r14d, %r14d
	movl	$-1, %r15d
	xorl	%ebx, %ebx
.L467loop:
	movsbl	(%r12,%rbx), %eax
	testl	%eax, %eax
	jz	.L467done
	subl	$97, %eax
	movl	%eax, %ebp
	cmpl	$0, %r15d
	jl	.L467fresh
	movl	%ebp, %edx
	subl	%r15d, %edx
	testl	%edx, %edx
	jns	.L467chk
	addl	$26, %edx
.L467chk:
	cmpl	$1, %edx
	jne	.L467fresh
	incl	%r14d
	jmp	.L467upd
.L467fresh:
	movl	$1, %r14d
.L467upd:
	movslq	%ebp, %rax
	cmpl	(%r13,%rax,4), %r14d
	jle	.L467nx
	movl	%r14d, (%r13,%rax,4)
.L467nx:
	movl	%ebp, %r15d
	incl	%ebx
	jmp	.L467loop
.L467done:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
.L467sum:
	cmpl	$26, %ecx
	jge	.L467ret
	addl	(%r13,%rcx,4), %eax
	incl	%ecx
	jmp	.L467sum
.L467ret:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findSubstringInWraproundString, .-findSubstringInWraproundString

	.bss
	.align	4
dp467:
	.zero	104