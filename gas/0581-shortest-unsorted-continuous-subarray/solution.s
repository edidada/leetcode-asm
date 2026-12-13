	.text
	.globl	findUnsortedSubarray
	.type	findUnsortedSubarray, @function
findUnsortedSubarray:
	xorl	%eax, %eax
	cmpl	$2, %esi
	jl	.L581ret
	movl	(%rdi), %r8d
	movl	$-1, %r9d
	movl	$1, %ecx
.L581fwd:
	cmpl	%esi, %ecx
	jge	.L581fwdd
	movl	(%rdi,%rcx,4), %edx
	cmpl	%r8d, %edx
	jl	.L581fwdhi
	movl	%edx, %r8d
	jmp	.L581fwdn
.L581fwdhi:
	movl	%ecx, %r9d
.L581fwdn:
	incl	%ecx
	jmp	.L581fwd
.L581fwdd:
	movslq	%esi, %rcx
	movl	-4(%rdi,%rcx,4), %r8d
	movl	$-1, %r10d
	leal	-2(%rsi), %ecx
.L581bwd:
	testl	%ecx, %ecx
	js	.L581bwdd
	movl	(%rdi,%rcx,4), %edx
	cmpl	%r8d, %edx
	jg	.L581bwdlo
	movl	%edx, %r8d
	jmp	.L581bwdn
.L581bwdlo:
	movl	%ecx, %r10d
.L581bwdn:
	decl	%ecx
	jmp	.L581bwd
.L581bwdd:
	cmpl	$0, %r9d
	jl	.L581ret
	movl	%r9d, %eax
	subl	%r10d, %eax
	incl	%eax
.L581ret:
	ret
	.size	findUnsortedSubarray, .-findUnsortedSubarray
	.section	.note.GNU-stack,"",@progbits
