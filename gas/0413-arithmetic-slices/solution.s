	.text
	.globl	numberOfArithmeticSlices
	.type	numberOfArithmeticSlices, @function
numberOfArithmeticSlices:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	cmpl	$3, %esi
	jl	.L413done
	movl	$2, %edx
.L413loop:
	cmpl	%esi, %edx
	jge	.L413done
	movl	(%rdi,%rdx,4), %r8d
	subl	-4(%rdi,%rdx,4), %r8d
	movl	-4(%rdi,%rdx,4), %r9d
	subl	-8(%rdi,%rdx,4), %r9d
	cmpl	%r9d, %r8d
	jne	.L413reset
	incl	%ecx
	addl	%ecx, %eax
	jmp	.L413next
.L413reset:
	xorl	%ecx, %ecx
.L413next:
	incl	%edx
	jmp	.L413loop
.L413done:
	ret
	.size	numberOfArithmeticSlices, .-numberOfArithmeticSlices
	.section	.note.GNU-stack,"",@progbits