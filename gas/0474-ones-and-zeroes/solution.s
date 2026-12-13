# LeetCode 474. Ones and Zeroes
# int findMaxForm(char **strs, int strsSize, int m, int n)

	.text
	.globl	findMaxForm
	.type	findMaxForm, @function
findMaxForm:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp

	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	%edx, %r14d
	movl	%ecx, %r15d

	leaq	dp474(%rip), %rbp
	movl	%r15d, %ecx
	incl	%ecx
	movl	%r14d, %eax
	incl	%eax
	imull	%ecx, %eax
	xorl	%edx, %edx
.L474z:
	cmpl	%eax, %edx
	jge	.L474zd
	movl	$0, (%rbp,%rdx,4)
	incl	%edx
	jmp	.L474z
.L474zd:
	xorl	%ebx, %ebx
.L474str:
	cmpl	%r13d, %ebx
	jge	.L474ret
	movq	(%r12,%rbx,8), %rdx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
.L474cs:
	movsbl	(%rdx), %eax
	testl	%eax, %eax
	jz	.L474csd
	cmpb	$48, %al
	jne	.L474c1
	incl	%r8d
	jmp	.L474csn
.L474c1:
	incl	%r9d
.L474csn:
	incq	%rdx
	jmp	.L474cs
.L474csd:
	movl	%r15d, %ecx
	incl	%ecx
	movl	%r14d, %r10d
.L474i:
	cmpl	%r8d, %r10d
	jl	.L474nstr
	movl	%r15d, %r11d
.L474j:
	cmpl	%r9d, %r11d
	jl	.L474ni
	movl	%r10d, %eax
	imull	%ecx, %eax
	addl	%r11d, %eax
	movl	%r10d, %edx
	subl	%r8d, %edx
	imull	%ecx, %edx
	movl	%r11d, %esi
	subl	%r9d, %esi
	addl	%esi, %edx
	movl	(%rbp,%rdx,4), %edi
	incl	%edi
	cmpl	(%rbp,%rax,4), %edi
	jle	.L474jdec
	movl	%edi, (%rbp,%rax,4)
.L474jdec:
	decl	%r11d
	jmp	.L474j
.L474ni:
	decl	%r10d
	jmp	.L474i
.L474nstr:
	incl	%ebx
	jmp	.L474str
.L474ret:
	movl	%r14d, %eax
	movl	%r15d, %ecx
	incl	%ecx
	imull	%ecx, %eax
	addl	%r15d, %eax
	movl	(%rbp,%rax,4), %eax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findMaxForm, .-findMaxForm

	.bss
	.align	4
dp474:
	.zero	40804