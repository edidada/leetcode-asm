	.text
	.globl	numSubarrayBoundedMax
	.type	numSubarrayBoundedMax, @function
numSubarrayBoundedMax:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	%edx, %r15d
	movl	%ecx, %ebx
	movl	%ebx, %esi
	call	cnt795
	movl	%eax, %r14d
	movl	%r15d, %eax
	subl	$1, %eax
	movl	%eax, %esi
	call	cnt795
	movl	%eax, %edx
	movl	%r14d, %eax
	subl	%edx, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	numSubarrayBoundedMax, .-numSubarrayBoundedMax
cnt795:
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
.L795l:
	cmpl	%r13d, %ecx
	jge	.L795ld
	movslq	%ecx, %rax
	movl	(%r12,%rax,4), %eax
	cmpl	%esi, %eax
	jg	.L795rst
	incl	%r8d
	addq	%r8, %r9
	jmp	.L795n
.L795rst:
	xorl	%r8d, %r8d
.L795n:
	incl	%ecx
	jmp	.L795l
.L795ld:
	movl	%r9d, %eax
	ret
	.section	.note.GNU-stack,"",@progbits