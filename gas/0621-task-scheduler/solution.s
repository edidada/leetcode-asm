	.text
	.globl	leastInterval
	.type	leastInterval, @function
leastInterval:
	leaq	f621(%rip), %r8
	xorl	%eax, %eax
	movl	$26, %ecx
.L621z:
	movl	%eax, -4(%r8,%rcx,4)
	decl	%ecx
	jnz	.L621z
	xorl	%ecx, %ecx
.L621cnt:
	cmpl	%esi, %ecx
	jge	.L621cntd
	movslq	%ecx, %rax
	movzbl	(%rdi,%rax), %eax
	subl	$65, %eax
	movslq	%eax, %rax
	incl	(%r8,%rax,4)
	incl	%ecx
	jmp	.L621cnt
.L621cntd:
	xorl	%r9d, %r9d
	xorl	%r10d, %r10d
	xorl	%ecx, %ecx
.L621m:
	cmpl	$26, %ecx
	jge	.L621md
	movl	(%r8,%rcx,4), %eax
	cmpl	%r9d, %eax
	jle	.L621nm
	movl	%eax, %r9d
	movl	$1, %r10d
	jmp	.L621mn
.L621nm:
	cmpl	%r9d, %eax
	jne	.L621mn
	incl	%r10d
.L621mn:
	incl	%ecx
	jmp	.L621m
.L621md:
	movl	%r9d, %eax
	decl	%eax
	movl	%edx, %ecx
	incl	%ecx
	imull	%ecx, %eax
	addl	%r10d, %eax
	cmpl	%esi, %eax
	jge	.L621ret
	movl	%esi, %eax
.L621ret:
	ret
	.size	leastInterval, .-leastInterval
	.bss
	.align	32
f621:
	.zero	104
	.section	.note.GNU-stack,"",@progbits
