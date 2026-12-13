	.text
	.globl	minSteps
	.type	minSteps, @function
minSteps:
	cmpl	$1, %edi
	jle	.L650zero
	leaq	dp650(%rip), %r9
	movl	$0, 4(%r9)
	movl	$2, %ecx
.L650outer:
	cmpl	%edi, %ecx
	jg	.L650done
	movslq	%ecx, %rax
	movl	%ecx, (%r9,%rax,4)
	movl	$2, %r8d
.L650inner:
	cmpl	%ecx, %r8d
	jge	.L650nexti
	movl	%ecx, %eax
	xorl	%edx, %edx
	divl	%r8d
	testl	%edx, %edx
	jnz	.L650nextj
	movslq	%eax, %r10
	movslq	%ecx, %r11
	movl	(%r9,%r10,4), %eax
	addl	%r8d, %eax
	cmpl	(%r9,%r11,4), %eax
	jge	.L650nextj
	movl	%eax, (%r9,%r11,4)
.L650nextj:
	incl	%r8d
	jmp	.L650inner
.L650nexti:
	incl	%ecx
	jmp	.L650outer
.L650done:
	movslq	%edi, %rax
	movl	(%r9,%rax,4), %eax
	ret
.L650zero:
	xorl	%eax, %eax
	ret
	.size	minSteps, .-minSteps
	.bss
	.align	32
dp650:
	.zero	4096
	.section	.note.GNU-stack,"",@progbits