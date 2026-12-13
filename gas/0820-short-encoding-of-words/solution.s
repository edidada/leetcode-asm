	.text
	.globl	minimumLengthEncoding
	.type	minimumLengthEncoding, @function
minimumLengthEncoding:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	len820(%rip), %r14
	leaq	ord820(%rip), %r15
	xorl	%ecx, %ecx
.L820len:
	cmpl	%r13d, %ecx
	jge	.L820s
	movslq	%ecx, %rax
	movq	(%r12,%rax,8), %rdx
	xorl	%r8d, %r8d
.L820l2:
	cmpb	$0, (%rdx,%r8)
	je	.L820l3
	incq	%r8
	jmp	.L820l2
.L820l3:
	movl	%r8d, (%r14,%rax,4)
	movl	%ecx, (%r15,%rax,4)
	incl	%ecx
	jmp	.L820len
.L820s:
	movl	$1, %ecx
.L820so:
	cmpl	%r13d, %ecx
	jge	.L820b
	movslq	%ecx, %rax
	movl	(%r15,%rax,4), %edx
	movslq	%edx, %r8
	movl	(%r14,%r8,4), %r9d
	movl	%ecx, %r10d
.L820si:
	testl	%r10d, %r10d
	je	.L820sp
	movslq	%r10d, %r11
	decq	%r11
	movslq	(%r15,%r11,4), %rbx
	movl	(%r14,%rbx,4), %eax
	cmpl	%r9d, %eax
	jge	.L820sp
	movl	%ebx, 4(%r15,%r11,4)
	decl	%r10d
	jmp	.L820si
.L820sp:
	movslq	%r10d, %r11
	movl	%edx, (%r15,%r11,4)
	incl	%ecx
	jmp	.L820so
.L820b:
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
.L820bl:
	cmpl	%r13d, %ecx
	jge	.L820done
	movslq	%ecx, %rax
	movslq	(%r15,%rax,4), %rbx
	movq	(%r12,%rbx,8), %r10
	movl	(%r14,%rbx,4), %r11d
	xorl	%edx, %edx
.L820ck:
	cmpl	%ecx, %edx
	jge	.L820add
	movslq	%edx, %rax
	movslq	(%r15,%rax,4), %rax
	movq	(%r12,%rax,8), %rsi
	movl	(%r14,%rax,4), %eax
	subl	%r11d, %eax
	movslq	%eax, %rbp
	xorl	%edi, %edi
.L820cmp:
	cmpl	%r11d, %edi
	jge	.L820next
	movslq	%edi, %rcx
	movzbl	(%r10,%rcx), %eax
	movslq	%edi, %r8
	addq	%rbp, %r8
	movzbl	(%rsi,%r8), %r8d
	cmpl	%r8d, %eax
	jne	.L820add
	incl	%edi
	jmp	.L820cmp
.L820next:
	incl	%ecx
	jmp	.L820bl
.L820add:
	leal	1(%r11d), %eax
	addl	%eax, %r9d
	incl	%ecx
	jmp	.L820bl
.L820done:
	movl	%r9d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	minimumLengthEncoding, .-minimumLengthEncoding
	.bss
	.align	32
len820:
	.zero	8400
ord820:
	.zero	8400
	.section	.note.GNU-stack,"",@progbits