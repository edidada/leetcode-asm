	.text
	.globl	lengthLongestPath
	.type	lengthLongestPath, @function
lengthLongestPath:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	leaq	len388(%rip), %r13
	xorl	%r14d, %r14d
	xorl	%ebx, %ebx
.L388line:
	cmpb	$0, (%r12,%rbx)
	je	.L388done
	xorl	%ecx, %ecx
.L388tabs:
	cmpb	$9, (%r12,%rbx)
	jne	.L388name
	incl	%ebx
	incl	%ecx
	jmp	.L388tabs
.L388name:
	movl	%ebx, %r15d
.L388scan:
	movzbl	(%r12,%rbx), %eax
	testb	%al, %al
	je	.L388endname
	cmpb	$10, %al
	je	.L388endname
	incl	%ebx
	jmp	.L388scan
.L388endname:
	movl	%ebx, %eax
	subl	%r15d, %eax
	xorl	%edx, %edx
	testl	%ecx, %ecx
	jz	.L388noprefix
	movl	-4(%r13,%rcx,4), %edx
	incl	%edx
.L388noprefix:
	movl	%edx, (%r13,%rcx,4)
	movl	%r15d, %esi
.L388checkdot:
	cmpl	%ebx, %esi
	jge	.L388nodot
	cmpb	$46, (%r12,%rsi)
	je	.L388isdot
	incl	%esi
	jmp	.L388checkdot
.L388isdot:
	movl	(%r13,%rcx,4), %edx
	addl	%eax, %edx
	cmpl	%r14d, %edx
	jle	.L388nodot
	movl	%edx, %r14d
.L388nodot:
	movl	(%r13,%rcx,4), %edx
	addl	%eax, %edx
	incl	%edx
	movl	%edx, (%r13,%rcx,4)
	cmpb	$10, (%r12,%rbx)
	jne	.L388done
	incl	%ebx
	jmp	.L388line
.L388done:
	movl	%r14d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	lengthLongestPath, .-lengthLongestPath
	.bss
	.align	32
len388:
	.zero	512
	.section	.note.GNU-stack,"",@progbits