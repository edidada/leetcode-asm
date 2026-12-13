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
	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	a823(%rip), %r14
	leaq	dp823(%rip), %r15
	xorl	%ecx, %ecx
.L823cp:
	cmpl	%r13d, %ecx
	jge	.L823i0
	movslq	%ecx, %rax
	movl	(%r12,%rax,4), %edx
	movl	%ecx, %r10d
.L823ci:
	testl	%r10d, %r10d
	je	.L823cp2
	movslq	%r10d, %r11
	decq	%r11
	movl	(%r14,%r11,4), %eax
	cmpl	%edx, %eax
	jle	.L823cp2
	movl	%eax, 4(%r14,%r11,4)
	decl	%r10d
	jmp	.L823ci
.L823cp2:
	movslq	%r10d, %r11
	movl	%edx, (%r14,%r11,4)
	incl	%ecx
	jmp	.L823cp
.L823i0:
	xorl	%ecx, %ecx
	xorl	%ebp, %ebp
.L823i:
	cmpl	%r13d, %ecx
	jge	.L823done
	movl	$1, %r11d
	xorl	%r10d, %r10d
.L823j:
	cmpl	%ecx, %r10d
	jge	.L823idp
	movslq	%r10d, %rax
	movl	(%r14,%rax,4), %ebx
	movslq	%ecx, %rax
	movl	(%r14,%rax,4), %eax
	xorl	%edx, %edx
	divl	%ebx
	testl	%edx, %edx
	jne	.L823jn
	movl	%eax, %r8d
	xorl	%r9d, %r9d
	movl	%ecx, %ebx
.L823bs:
	cmpl	%ebx, %r9d
	jg	.L823jn
	movl	%r9d, %esi
	addl	%ebx, %esi
	sarl	$1, %esi
	movslq	%esi, %rax
	movl	(%r14,%rax,4), %edi
	cmpl	%r8d, %edi
	je	.L823fd
	jl	.L823lo
	leal	-1(%rsi), %ebx
	jmp	.L823bs
.L823lo:
	leal	1(%rsi), %r9d
	jmp	.L823bs
.L823fd:
	movslq	%r10d, %rax
	movl	(%r15,%rax,4), %eax
	movslq	%esi, %rsi
	movl	(%r15,%rsi,4), %edi
	imulq	%rdi, %rax
	movl	$1000000007, %edi
	xorl	%edx, %edx
	divq	%rdi
	addl	%edx, %r11d
	cmpl	$1000000007, %r11d
	jl	.L823jn
	subl	$1000000007, %r11d
.L823jn:
	incl	%r10d
	jmp	.L823j
.L823idp:
	addl	$1, %r11d
	cmpl	$1000000007, %r11d
	jl	.L823st
	subl	$1000000007, %r11d
.L823st:
	movslq	%ecx, %rax
	movl	%r11d, (%r15,%rax,4)
	movl	%r11d, %eax
	addq	%rax, %rbp
	movq	$1000000007, %rdi
	movq	%rbp, %rax
	xorl	%edx, %edx
	divq	%rdi
	movq	%rdx, %rbp
	incl	%ecx
	jmp	.L823i
.L823done:
	movl	%ebp, %eax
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
	.zero	4400
dp823:
	.zero	4400
	.section	.note.GNU-stack,"",@progbits