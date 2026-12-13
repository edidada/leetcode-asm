	.text
	.globl	superPow
	.type	superPow, @function
superPow:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rsi, %r12
	movl	%edx, %r13d
	movl	%edi, %eax
	xorl	%edx, %edx
	movl	$1337, %ecx
	divl	%ecx
	movl	%edx, %r14d
	movl	$1, %ebx
	xorl	%r15d, %r15d
.L372loop:
	cmpl	%r13d, %r15d
	jge	.L372done
	movl	%ebx, %edi
	movl	$10, %esi
	call	powmod372
	movl	%eax, %ebx
	movslq	%r15d, %rcx
	movl	(%r12,%rcx,4), %esi
	movl	%r14d, %edi
	call	powmod372
	imull	%ebx, %eax
	xorl	%edx, %edx
	movl	$1337, %ecx
	divl	%ecx
	movl	%edx, %ebx
	incl	%r15d
	jmp	.L372loop
.L372done:
	movl	%ebx, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	superPow, .-superPow

powmod372:
	movl	$1, %r11d
	movl	%edi, %ecx
	movl	%esi, %r8d
	movl	$1337, %r10d
.L372pl:
	testl	%r8d, %r8d
	je	.L372pd
	testl	$1, %r8d
	je	.L372skip
	movl	%r11d, %eax
	imull	%ecx, %eax
	xorl	%edx, %edx
	divl	%r10d
	movl	%edx, %r11d
.L372skip:
	movl	%ecx, %eax
	imull	%ecx, %eax
	xorl	%edx, %edx
	divl	%r10d
	movl	%edx, %ecx
	shrl	$1, %r8d
	jmp	.L372pl
.L372pd:
	movl	%r11d, %eax
	ret
	.section	.note.GNU-stack,"",@progbits