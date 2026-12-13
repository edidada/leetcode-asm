# 335. Self Crossing
	.text
	.globl	isSelfCrossing
	.type	isSelfCrossing, @function
isSelfCrossing:
	xorl	%eax, %eax
	cmpl	$4, %esi
	jl	.L335ret
	movl	$3, %ecx
.L335loop:
	cmpl	%esi, %ecx
	jge	.L335ret
	movslq	%ecx, %r8
	movl	(%rdi,%r8,4), %r9d
	movl	-8(%rdi,%r8,4), %r10d
	cmpl	%r10d, %r9d
	jl	.L335c2
	movl	-4(%rdi,%r8,4), %r11d
	movl	-12(%rdi,%r8,4), %edx
	cmpl	%edx, %r11d
	jg	.L335c2
	movl	$1, %eax
	jmp	.L335ret
.L335c2:
	cmpl	$4, %ecx
	jl	.L335c3
	movl	-4(%rdi,%r8,4), %r11d
	movl	-12(%rdi,%r8,4), %edx
	cmpl	%edx, %r11d
	jne	.L335c3
	movl	(%rdi,%r8,4), %r9d
	movslq	%ecx, %rax
	movl	-16(%rdi,%rax,4), %r10d
	addl	%r10d, %r9d
	movl	-8(%rdi,%rax,4), %r10d
	cmpl	%r10d, %r9d
	jl	.L335c3
	movl	$1, %eax
	jmp	.L335ret
.L335c3:
	cmpl	$5, %ecx
	jl	.L335next
	movslq	%ecx, %rax
	movl	-8(%rdi,%rax,4), %r9d
	movl	-16(%rdi,%rax,4), %r10d
	cmpl	%r10d, %r9d
	jl	.L335next
	movl	-12(%rdi,%rax,4), %r9d
	movl	-4(%rdi,%rax,4), %r10d
	cmpl	%r10d, %r9d
	jl	.L335next
	movl	(%rdi,%rax,4), %r9d
	addl	-16(%rdi,%rax,4), %r9d
	cmpl	-8(%rdi,%rax,4), %r9d
	jl	.L335next
	movl	-4(%rdi,%rax,4), %r9d
	addl	-20(%rdi,%rax,4), %r9d
	cmpl	-12(%rdi,%rax,4), %r9d
	jl	.L335next
	movl	$1, %eax
	jmp	.L335ret
.L335next:
	incl	%ecx
	jmp	.L335loop
.L335ret:
	ret
	.size	isSelfCrossing, .-isSelfCrossing