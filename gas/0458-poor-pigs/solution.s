	.text
	.globl	poorPigs
	.type	poorPigs, @function
poorPigs:
	movl	%edx, %eax
	xorl	%edx, %edx
	divl	%esi
	incl	%eax
	movl	%eax, %r8d
	xorl	%ecx, %ecx
	movl	$1, %eax
.L458loop:
	cmpl	%edi, %eax
	jae	.L458done
	imull	%r8d, %eax
	incl	%ecx
	jmp	.L458loop
.L458done:
	movl	%ecx, %eax
	ret
	.size	poorPigs, .-poorPigs
	.section	.note.GNU-stack,"",@progbits
