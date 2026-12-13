	.text
	.globl	numPermsDISequence
	.type	numPermsDISequence, @function
numPermsDISequence:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp
	movq	%rdi, %r12
	xorl	%ecx, %ecx
.Llen:
	cmpb	$0, (%r12,%rcx)
	je	.Llend
	incl	%ecx
	jmp	.Llen
.Llend:
	leal	1(%ecx), %r13d
	leaq	pv903(%rip), %r14
	leaq	cv903(%rip), %r15
	movl	$1, (%r14)
	movl	$1, %ebx
.Lrow:
	cmpl	%r13d, %ebx
	jge	.Lrowd
	movl	%ebx, %eax
	decl	%eax
	movslq	%eax, %rax
	movzbl	(%r12,%rax), %eax
	cmpl	$73, %eax
	jne	.Ldec
	# increasing: cur[0]=0, cur[j]=cur[j-1]+prev[j-1]
	xorl	%ecx, %ecx
	movl	$0, (%r15)
	movl	$1, %ecx
.Linc:
	cmpl	%ebx, %ecx
	jg	.Lincd
	movslq	%ecx, %rax
	movl	-4(%r15,%rax,4), %edx
	movl	-4(%r14,%rax,4), %esi
	addl	%esi, %edx
	cmpl	$1000000007, %edx
	jl	.Lincn
	subl	$1000000007, %edx
.Lincn:
	movl	%edx, (%r15,%rax,4)
	incl	%ecx
	jmp	.Linc
.Lincd:
	jmp	.Lswap
.Ldec:
	# decreasing: cur[i]=0, cur[j]=cur[j+1]+prev[j]
	movslq	%ebx, %rax
	movl	$0, (%r15,%rax,4)
	movl	%ebx, %ecx
	decl	%ecx
.Ldec2:
	testl	%ecx, %ecx
	js	.Lswap
	movslq	%ecx, %rax
	movl	4(%r15,%rax,4), %edx
	movl	(%r14,%rax,4), %esi
	addl	%esi, %edx
	cmpl	$1000000007, %edx
	jl	.Ldecn
	subl	$1000000007, %edx
.Ldecn:
	movl	%edx, (%r15,%rax,4)
	decl	%ecx
	jmp	.Ldec2
.Lswap:
	movq	%r14, %rax
	movq	%r15, %r14
	movq	%rax, %r15
	incl	%ebx
	jmp	.Lrow
.Lrowd:
	# answer: sum prev[0..len]
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
.Lsum:
	cmpl	%r13d, %ecx
	jge	.Lsumd
	movslq	%ecx, %rax
	movl	(%r14,%rax,4), %eax
	addl	%eax, %r8d
	cmpl	$1000000007, %r8d
	jl	.Lsumn
	subl	$1000000007, %r8d
.Lsumn:
	incl	%ecx
	jmp	.Lsum
.Lsumd:
	movl	%r8d, %eax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	numPermsDISequence, .-numPermsDISequence
	.bss
	.align	32
pv903:
	.zero	4096
cv903:
	.zero	4096
	.section	.note.GNU-stack,"",@progbits
