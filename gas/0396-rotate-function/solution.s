# 396. Rotate Function
	.text
	.globl	maxRotateFunction
	.type	maxRotateFunction, @function
maxRotateFunction:
	testl	%esi, %esi
	jz	.L396zero
	xorl	%eax, %eax
	xorl	%edx, %edx
	xorl	%ecx, %ecx
.L396loop:
	cmpl	%esi, %ecx
	jge	.L396ld
	movslq	%ecx, %r8
	movl	(%rdi,%r8,4), %r9d
	addl	%r9d, %eax
	imull	%ecx, %r9d
	addl	%r9d, %edx
	incl	%ecx
	jmp	.L396loop
.L396ld:
	movl	%edx, %r10d
	movl	$1, %ecx
.L396calc:
	cmpl	%esi, %ecx
	jge	.L396fin
	movl	%esi, %r8d
	subl	%ecx, %r8d
	movslq	%r8d, %r8
	movl	(%rdi,%r8,4), %r9d
	imull	%esi, %r9d
	subl	%r9d, %edx
	addl	%eax, %edx
	cmpl	%r10d, %edx
	jle	.L396next
	movl	%edx, %r10d
.L396next:
	incl	%ecx
	jmp	.L396calc
.L396fin:
	movl	%r10d, %eax
	ret
.L396zero:
	xorl	%eax, %eax
	ret
	.size	maxRotateFunction, .-maxRotateFunction