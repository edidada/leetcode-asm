	.text
	.globl	findPaths
	.type	findPaths, @function
findPaths:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$40, %rsp
	movl	%edi, 16(%rsp)
	movl	%esi, 20(%rsp)
	movl	%edx, 24(%rsp)
	movl	%ecx, 28(%rsp)
	movl	%r8d, 32(%rsp)
	leaq	a576(%rip), %r12
	leaq	b576(%rip), %r13
	movl	16(%rsp), %eax
	imull	20(%rsp), %eax
	movl	%eax, %ecx
	movq	%r12, %rdi
	xorl	%eax, %eax
.L576z1:
	movl	%eax, (%rdi)
	addq	$4, %rdi
	decl	%ecx
	jnz	.L576z1
	movl	16(%rsp), %eax
	imull	20(%rsp), %eax
	movl	%eax, %ecx
	movq	%r13, %rdi
	xorl	%eax, %eax
.L576z2:
	movl	%eax, (%rdi)
	addq	$4, %rdi
	decl	%ecx
	jnz	.L576z2
	movl	28(%rsp), %eax
	imull	20(%rsp), %eax
	addl	32(%rsp), %eax
	movslq	%eax, %rax
	movl	$1, (%r12,%rax,4)
	xorl	%r14d, %r14d
	xorl	%r15d, %r15d
	movl	$1000000007, %r11d
.L576step:
	cmpl	24(%rsp), %r15d
	jge	.L576done
	movl	16(%rsp), %eax
	imull	20(%rsp), %eax
	movl	%eax, %ecx
	movq	%r13, %rdi
	xorl	%eax, %eax
.L576cb:
	movl	%eax, (%rdi)
	addq	$4, %rdi
	decl	%ecx
	jnz	.L576cb
	xorl	%ebx, %ebx
.L576row:
	cmpl	16(%rsp), %ebx
	jge	.L576rowd
	xorl	%ebp, %ebp
.L576col:
	cmpl	20(%rsp), %ebp
	jge	.L576cold
	movl	%ebx, %eax
	imull	20(%rsp), %eax
	addl	%ebp, %eax
	movslq	%eax, %r10
	movl	(%r12,%r10,4), %r8d
	testl	%r8d, %r8d
	je	.L576nextcol
	xorl	%r9d, %r9d
.L576dir:
	cmpl	$4, %r9d
	jge	.L576nextcol
	movl	%ebx, %eax
	movl	%ebp, %edx
	cmpl	$1, %r9d
	je	.L576k1
	cmpl	$2, %r9d
	je	.L576k2
	cmpl	$3, %r9d
	je	.L576k3
	decl	%eax
	jmp	.L576chk
.L576k1:
	incl	%eax
	jmp	.L576chk
.L576k2:
	decl	%edx
	jmp	.L576chk
.L576k3:
	incl	%edx
.L576chk:
	testl	%eax, %eax
	js	.L576out
	cmpl	16(%rsp), %eax
	jge	.L576out
	testl	%edx, %edx
	js	.L576out
	cmpl	20(%rsp), %edx
	jge	.L576out
	imull	20(%rsp), %eax
	addl	%edx, %eax
	movslq	%eax, %rax
	movl	(%r13,%rax,4), %r10d
	addl	%r8d, %r10d
	cmpl	%r11d, %r10d
	jl	.L576st
	subl	%r11d, %r10d
.L576st:
	movl	%r10d, (%r13,%rax,4)
	jmp	.L576dirn
.L576out:
	addq	%r8, %r14
.L576dirn:
	incl	%r9d
	jmp	.L576dir
.L576nextcol:
	incl	%ebp
	jmp	.L576col
.L576cold:
	incl	%ebx
	jmp	.L576row
.L576rowd:
	movq	%r12, %rax
	movq	%r13, %r12
	movq	%rax, %r13
	incl	%r15d
	jmp	.L576step
.L576done:
	movq	%r14, %rax
	movl	$1000000007, %ecx
	xorl	%edx, %edx
	divq	%rcx
	movq	%rdx, %rax
	addq	$40, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findPaths, .-findPaths
	.bss
	.align	32
a576:
	.zero	10404
b576:
	.zero	10404
	.section	.note.GNU-stack,"",@progbits
