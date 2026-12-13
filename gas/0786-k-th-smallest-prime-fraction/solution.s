	.text
	.globl	kthSmallestPrimeFraction
	.type	kthSmallestPrimeFraction, @function
kthSmallestPrimeFraction:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$56, %rsp
	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	%edx, %r14d
	movq	%rcx, 40(%rsp)
	xorl	%eax, %eax
	movq	%rax, (%rsp)
	movabsq	$0x3FF0000000000000, %rax
	movq	%rax, 8(%rsp)
	xorl	%r10d, %r10d
.L786it:
	cmpl	$80, %r10d
	jge	.L786itd
	movsd	(%rsp), %xmm0
	addsd	8(%rsp), %xmm0
	mulsd	half786(%rip), %xmm0
	movsd	%xmm0, 32(%rsp)
	xorl	%ebp, %ebp
	movl	$0, 16(%rsp)
	movl	$1, 20(%rsp)
	movl	$1, %ebx
	xorl	%r15d, %r15d
.L786il:
	leal	1(%r15), %eax
	cmpl	%eax, %ebx
	jge	.L786jm
	movl	%eax, %ebx
.L786jm:
	cmpl	%r13d, %ebx
	jge	.L786wd
	movslq	%r15d, %rax
	movl	(%r12,%rax,4), %eax
	cvtsi2sdl	%eax, %xmm1
	movslq	%ebx, %rcx
	movl	(%r12,%rcx,4), %ecx
	cvtsi2sdl	%ecx, %xmm2
	mulsd	32(%rsp), %xmm2
	comisd	%xmm2, %xmm1
	jbe	.L786wd
	incl	%ebx
	jmp	.L786jm
.L786wd:
	cmpl	%r13d, %ebx
	jge	.L786inext
	movl	%r13d, %eax
	subl	%ebx, %eax
	addl	%eax, %ebp
	movslq	%r15d, %rax
	movl	(%r12,%rax,4), %eax
	imull	20(%rsp), %eax
	movslq	%ebx, %rcx
	movl	(%r12,%rcx,4), %ecx
	imull	16(%rsp), %ecx
	cmpl	%ecx, %eax
	jle	.L786inext
	movslq	%r15d, %rax
	movl	(%r12,%rax,4), %eax
	movl	%eax, 16(%rsp)
	movslq	%ebx, %rcx
	movl	(%r12,%rcx,4), %ecx
	movl	%ecx, 20(%rsp)
.L786inext:
	incl	%r15d
	movl	%r13d, %eax
	decl	%eax
	cmpl	%eax, %r15d
	jl	.L786il
	cmpl	%r14d, %ebp
	jl	.L786small
	movsd	32(%rsp), %xmm0
	movsd	%xmm0, 8(%rsp)
	movl	16(%rsp), %eax
	movl	%eax, 24(%rsp)
	movl	20(%rsp), %eax
	movl	%eax, 28(%rsp)
	jmp	.L786cont
.L786small:
	movsd	32(%rsp), %xmm0
	movsd	%xmm0, (%rsp)
.L786cont:
	incl	%r10d
	jmp	.L786it
.L786itd:
	leaq	res786(%rip), %rax
	movl	24(%rsp), %ecx
	movl	%ecx, (%rax)
	movl	28(%rsp), %ecx
	movl	%ecx, 4(%rax)
	movq	40(%rsp), %rcx
	movl	$2, (%rcx)
	addq	$56, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	kthSmallestPrimeFraction, .-kthSmallestPrimeFraction
	.section	.rodata
	.align	8
half786:
	.quad	4602678819172646912
	.bss
	.align	32
res786:
	.zero	16
	.section	.note.GNU-stack,"",@progbits