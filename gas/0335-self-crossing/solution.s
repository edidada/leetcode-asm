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
	cmpl	-12(%rdi,%r8,4), %r11d
	jg	.L335c2
	movl	$1, %eax
	jmp	.L335ret
.L335c2:
	cmpl	$4, %ecx
	jl	.L335c3
	movl	-4(%rdi,%r8,4), %r11d
	cmpl	-12(%rdi,%r8,4), %r11d
	jne	.L335c3
	movl	(%rdi,%r8,4), %edx
	addl	-16(%rdi,%r8,4), %edx
	cmpl	-8(%rdi,%r8,4), %edx
	jl	.L335c3
	movl	$1, %eax
	jmp	.L335ret
.L335c3:
	cmpl	$5, %ecx
	jl	.L335next
	movl	-8(%rdi,%r8,4), %edx
	cmpl	-16(%rdi,%r8,4), %edx
	jl	.L335next
	movl	-12(%rdi,%r8,4), %edx
	cmpl	-4(%rdi,%r8,4), %edx
	jl	.L335next
	movl	(%rdi,%r8,4), %edx
	addl	-16(%rdi,%r8,4), %edx
	cmpl	-8(%rdi,%r8,4), %edx
	jl	.L335next
	movl	-4(%rdi,%r8,4), %edx
	addl	-20(%rdi,%r8,4), %edx
	cmpl	-12(%rdi,%r8,4), %edx
	jl	.L335next
	movl	$1, %eax
	jmp	.L335ret
.L335next:
	incl	%ecx
	jmp	.L335loop
.L335ret:
	ret
	.size	isSelfCrossing, .-isSelfCrossing