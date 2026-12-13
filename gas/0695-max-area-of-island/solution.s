	.text
	.globl	maxAreaOfIsland
	.type	maxAreaOfIsland, @function
maxAreaOfIsland:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	leaq	stk695(%rip), %r15
	movl	%esi, %ebx
	movl	(%rdx), %r12d
	xorl	%r13d, %r13d
	xorl	%r10d, %r10d
.L695kloop:
	movl	%ebx, %eax
	imull	%r12d, %eax
	cmpl	%eax, %r10d
	jge	.L695done
	movl	%r10d, %eax
	xorl	%edx, %edx
	divl	%r12d
	movslq	%eax, %rcx
	movq	(%rdi,%rcx,8), %rsi
	movslq	%edx, %rcx
	cmpl	$1, (%rsi,%rcx,4)
	jne	.L695knext
	movl	$0, (%rsi,%rcx,4)
	movl	%r10d, (%r15)
	movl	$1, %r14d
	xorl	%esi, %esi
.L695bfs:
	testl	%r14d, %r14d
	jz	.L695bfsd
	decl	%r14d
	movslq	%r14d, %rax
	movl	(%r15,%rax,4), %eax
	incl	%esi
	xorl	%edx, %edx
	divl	%r12d
	movl	%eax, %r9d
	movl	%edx, %r11d
	movl	%r9d, %ecx
	decl	%ecx
	js	.L695u1
	movslq	%ecx, %rcx
	movq	(%rdi,%rcx,8), %rcx
	movslq	%r11d, %rax
	cmpl	$1, (%rcx,%rax,4)
	jne	.L695u1
	movl	$0, (%rcx,%rax,4)
	movl	%r9d, %ecx
	imull	%r12d, %ecx
	addl	%r11d, %ecx
	subl	%r12d, %ecx
	movslq	%r14d, %rax
	movl	%ecx, (%r15,%rax,4)
	incl	%r14d
.L695u1:
	movl	%r9d, %ecx
	incl	%ecx
	cmpl	%ebx, %ecx
	jge	.L695d1
	movslq	%ecx, %rcx
	movq	(%rdi,%rcx,8), %rcx
	movslq	%r11d, %rax
	cmpl	$1, (%rcx,%rax,4)
	jne	.L695d1
	movl	$0, (%rcx,%rax,4)
	movl	%r9d, %ecx
	imull	%r12d, %ecx
	addl	%r11d, %ecx
	addl	%r12d, %ecx
	movslq	%r14d, %rax
	movl	%ecx, (%r15,%rax,4)
	incl	%r14d
.L695d1:
	movl	%r11d, %ecx
	decl	%ecx
	js	.L695l1
	movslq	%r9d, %rax
	movq	(%rdi,%rax,8), %rax
	movslq	%ecx, %rcx
	cmpl	$1, (%rax,%rcx,4)
	jne	.L695l1
	movl	$0, (%rax,%rcx,4)
	movl	%r9d, %ecx
	imull	%r12d, %ecx
	addl	%r11d, %ecx
	decl	%ecx
	movslq	%r14d, %rax
	movl	%ecx, (%r15,%rax,4)
	incl	%r14d
.L695l1:
	movl	%r11d, %ecx
	incl	%ecx
	cmpl	%r12d, %ecx
	jge	.L695r1
	movslq	%r9d, %rax
	movq	(%rdi,%rax,8), %rax
	movslq	%ecx, %rcx
	cmpl	$1, (%rax,%rcx,4)
	jne	.L695r1
	movl	$0, (%rax,%rcx,4)
	movl	%r9d, %ecx
	imull	%r12d, %ecx
	addl	%r11d, %ecx
	incl	%ecx
	movslq	%r14d, %rax
	movl	%ecx, (%r15,%rax,4)
	incl	%r14d
.L695r1:
	jmp	.L695bfs
.L695bfsd:
	cmpl	%r13d, %esi
	jle	.L695knext
	movl	%esi, %r13d
.L695knext:
	incl	%r10d
	jmp	.L695kloop
.L695done:
	movl	%r13d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	maxAreaOfIsland, .-maxAreaOfIsland
	.bss
	.align	32
stk695:
	.zero	32768
	.section	.note.GNU-stack,"",@progbits