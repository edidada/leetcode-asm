	.text
	.globl	countSubstrings
	.type	countSubstrings, @function
countSubstrings:
	xorl	%r8d, %r8d
.L647len:
	cmpb	$0, (%rdi,%r8)
	je	.L647got
	incl	%r8d
	jmp	.L647len
.L647got:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
.L647outer:
	cmpl	%r8d, %ecx
	jge	.L647done
	movl	%ecx, %r9d
	movl	%ecx, %r10d
.L647odd:
	cmpl	$0, %r9d
	jl	.L647odde
	cmpl	%r8d, %r10d
	jge	.L647odde
	movslq	%r9d, %r11
	movzbl	(%rdi,%r11), %edx
	movslq	%r10d, %r11
	cmpb	(%rdi,%r11), %dl
	jne	.L647odde
	incl	%eax
	decl	%r9d
	incl	%r10d
	jmp	.L647odd
.L647odde:
	movl	%ecx, %r9d
	leal	1(%rcx), %r10d
.L647even:
	cmpl	$0, %r9d
	jl	.L647evene
	cmpl	%r8d, %r10d
	jge	.L647evene
	movslq	%r9d, %r11
	movzbl	(%rdi,%r11), %edx
	movslq	%r10d, %r11
	cmpb	(%rdi,%r11), %dl
	jne	.L647evene
	incl	%eax
	decl	%r9d
	incl	%r10d
	jmp	.L647even
.L647evene:
	incl	%ecx
	jmp	.L647outer
.L647done:
	ret
	.size	countSubstrings, .-countSubstrings
	.section	.note.GNU-stack,"",@progbits