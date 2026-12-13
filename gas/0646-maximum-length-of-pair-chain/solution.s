	.text
	.globl	findLongestChain
	.type	findLongestChain, @function
findLongestChain:
	leaq	l646(%rip), %r11
	leaq	r646(%rip), %r10
	movl	%esi, %ecx
	xorl	%eax, %eax
.L646copy:
	cmpl	%ecx, %eax
	jge	.L646sort
	movslq	%eax, %r8
	movq	(%rdi,%r8,8), %r9
	movl	(%r9), %edx
	movl	%edx, (%r11,%r8,4)
	movl	4(%r9), %edx
	movl	%edx, (%r10,%r8,4)
	incl	%eax
	jmp	.L646copy
.L646sort:
	movl	$1, %eax
.L646outer:
	cmpl	%ecx, %eax
	jge	.L646greedy
	movslq	%eax, %r8
	movl	(%r10,%r8,4), %edx
	movl	(%r11,%r8,4), %r9d
	movl	%eax, %r8d
	decl	%r8d
.L646inner:
	cmpl	$0, %r8d
	jl	.L646place
	movslq	%r8d, %rdi
	movl	(%r10,%rdi,4), %esi
	cmpl	%edx, %esi
	jle	.L646place
	movl	%esi, 4(%r10,%rdi,4)
	movl	(%r11,%rdi,4), %esi
	movl	%esi, 4(%r11,%rdi,4)
	decl	%r8d
	jmp	.L646inner
.L646place:
	movslq	%r8d, %rdi
	movl	%edx, 4(%r10,%rdi,4)
	movl	%r9d, 4(%r11,%rdi,4)
	incl	%eax
	jmp	.L646outer
.L646greedy:
	xorl	%eax, %eax
	movl	$0x80000000, %edx
	xorl	%r8d, %r8d
.L646gl:
	cmpl	%ecx, %r8d
	jge	.L646done
	movslq	%r8d, %rdi
	movl	(%r11,%rdi,4), %esi
	cmpl	%edx, %esi
	jle	.L646gn
	incl	%eax
	movl	(%r10,%rdi,4), %edx
.L646gn:
	incl	%r8d
	jmp	.L646gl
.L646done:
	ret
	.size	findLongestChain, .-findLongestChain
	.bss
	.align	32
l646:
	.zero	4096
r646:
	.zero	4096
	.section	.note.GNU-stack,"",@progbits