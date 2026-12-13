	.text
	.globl	numFactoredBinaryTrees
	.type	numFactoredBinaryTrees, @function
numFactoredBinaryTrees:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp
	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	a823(%rip), %r14
	leaq	dp823(%rip), %r15
	xorl	%ecx, %ecx
.Lcp:
	cmpl	%r13d, %ecx
	jge	.Lcpd
	movslq	%ecx, %rax
	movl	(%r12,%rax,4), %edx
	movl	%edx, (%r14,%rax,4)
	movl	$1, (%r15,%rax,4)
	incl	%ecx
	jmp	.Lcp
.Lcpd:
	movl	$1, %ebx
.Ls1:
	cmpl	%r13d, %ebx
	jge	.Ls1d
	movslq	%ebx, %rax
	movl	(%r14,%rax,4), %ebp
	movl	%ebx, %ecx
	decl	%ecx
.Ls2:
	testl	%ecx, %ecx
	js	.Ls3
	movslq	%ecx, %rax
	movl	(%r14,%rax,4), %edx
	cmpl	%ebp, %edx
	jle	.Ls3
	movl	%edx, 4(%r14,%rax,4)
	decl	%ecx
	jmp	.Ls2
.Ls3:
	movslq	%ecx, %rax
	movl	%ebp, 4(%r14,%rax,4)
	incl	%ebx
	jmp	.Ls1
.Ls1d:
	# hash build: hv823[h] = value (0 means empty), hi823[h] = index+1
	leaq	hv823(%rip), %rdi
	leaq	hi823(%rip), %rsi
	xorl	%ecx, %ecx
.Lhz:
	cmpl	$2048, %ecx
	jge	.Lhzd
	movl	$0, (%rsi,%rcx,4)
	incl	%ecx
	jmp	.Lhz
.Lhzd:
	xorl	%ecx, %ecx
.Lhb:
	cmpl	%r13d, %ecx
	jge	.Lhbd
	movslq	%ecx, %rax
	movl	(%r14,%rax,4), %edx
	movl	%edx, %r8d
	imull	$2654435761, %r8d, %r8d
	shrl	$21, %r8d
.Lhp:
	movl	%r8d, %r9d
	movslq	%r9d, %r9
	movl	(%rsi,%r9,4), %r10d
	testl	%r10d, %r10d
	je	.Lhput
	incl	%r8d
	andl	$2047, %r8d
	jmp	.Lhp
.Lhput:
	movl	%edx, (%rdi,%r9,4)
	leal	1(%ecx), %r10d
	movl	%r10d, (%rsi,%r9,4)
	incl	%ecx
	jmp	.Lhb
.Lhbd:
	xorl	%ebx, %ebx
.Li:
	cmpl	%r13d, %ebx
	jge	.Lid
	xorl	%ebp, %ebp
.Lj:
	cmpl	%ebx, %ebp
	jge	.Ljd
	movslq	%ebx, %rax
	movl	(%r14,%rax,4), %r8d
	movslq	%ebp, %rax
	movl	(%r14,%rax,4), %ecx
	movl	%r8d, %eax
	xorl	%edx, %edx
	divl	%ecx
	testl	%edx, %edx
	jne	.Ljn
	movl	%eax, %r9d
	# hash lookup r9d
	movl	%r9d, %r8d
	imull	$2654435761, %r8d, %r8d
	shrl	$21, %r8d
.Lhl:
	movl	%r8d, %r10d
	movslq	%r10d, %r10
	movl	(%rsi,%r10,4), %r11d
	testl	%r11d, %r11d
	je	.Ljn
	movl	(%rdi,%r10,4), %eax
	cmpl	%r9d, %eax
	je	.Lfound
	incl	%r8d
	andl	$2047, %r8d
	jmp	.Lhl
.Lfound:
	decl	%r11d
	movl	$1, %r8d
	movslq	%ebp, %rdi
	movl	(%r15,%rdi,4), %r9d
	imulq	%r9, %r8
	movslq	%r11d, %r11
	movl	(%r15,%r11,4), %r9d
	imulq	%r9, %r8
	movq	%r8, %rax
	movq	$1000000007, %rcx
	xorl	%edx, %edx
	divq	%rcx
	movl	%edx, %esi
	movslq	%ebx, %rax
	addl	(%r15,%rax,4), %esi
	movl	%esi, (%r15,%rax,4)
	leaq	hv823(%rip), %rdi
	leaq	hi823(%rip), %rsi
.Ljn:
	incl	%ebp
	jmp	.Lj
.Ljd:
	incl	%ebx
	jmp	.Li
.Lid:
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
.Lsum:
	cmpl	%r13d, %ecx
	jge	.Lsumd
	movslq	%ecx, %rax
	movl	(%r15,%rax,4), %eax
	addq	%rax, %r8
	incl	%ecx
	jmp	.Lsum
.Lsumd:
	movq	%r8, %rax
	movq	$1000000007, %rcx
	xorl	%edx, %edx
	divq	%rcx
	movl	%edx, %eax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	numFactoredBinaryTrees, .-numFactoredBinaryTrees
	.bss
	.align	32
a823:
	.zero	4096
dp823:
	.zero	4096
hv823:
	.zero	8192
hi823:
	.zero	8192
	.section	.note.GNU-stack,"",@progbits
