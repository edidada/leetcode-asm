	.text
	.globl	removeStones
	.type	removeStones, @function
removeStones:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	par947(%rip), %rdi
	movl	%r13d, %ecx
.L947zi:
	movl	%ecx, %eax
	decl	%eax
	movl	%eax, (%rdi,%rax,4)
	decl	%ecx
	jne	.L947zi
	xorl	%r8d, %r8d
.L947il:
	cmpl	%r13d, %r8d
	jge	.L947ild
	movl	%r8d, %r9d
	incl	%r9d
.L947jl:
	cmpl	%r13d, %r9d
	jge	.L947jld
	movslq	%r8d, %rax
	movq	(%r12,%rax,8), %rdx
	movslq	%r9d, %rcx
	movq	(%r12,%rcx,8), %rsi
	movl	(%rdx), %eax
	cmpl	(%rsi), %eax
	je	.L947un
	movl	4(%rdx), %eax
	cmpl	4(%rsi), %eax
	jne	.L947jn
.L947un:
	movslq	%r8d, %rax
	movl	(%rdi,%rax,4), %ecx
.L947fa:
	movslq	%ecx, %rdx
	cmpl	(%rdi,%rdx,4), %ecx
	je	.L947fad
	movl	(%rdi,%rdx,4), %ecx
	jmp	.L947fa
.L947fad:
	movslq	%r9d, %rdx
	movl	(%rdi,%rdx,4), %esi
.L947fb:
	movslq	%esi, %rax
	cmpl	(%rdi,%rax,4), %esi
	je	.L947fbd
	movl	(%rdi,%rax,4), %esi
	jmp	.L947fb
.L947fbd:
	cmpl	%esi, %ecx
	je	.L947jn
	movslq	%r9d, %rdx
	movslq	%ecx, %rax
	movl	%eax, (%rdi,%rdx,4)
.L947jn:
	incl	%r9d
	jmp	.L947jl
.L947jld:
	incl	%r8d
	jmp	.L947il
.L947ild:
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
.L947cnt:
	cmpl	%r13d, %ecx
	jge	.L947cntd
	movslq	%ecx, %rax
	movl	(%rdi,%rax,4), %eax
	cmpl	%ecx, %eax
	jne	.L947cnn
	incl	%r9d
.L947cnn:
	incl	%ecx
	jmp	.L947cnt
.L947cntd:
	movl	%r13d, %eax
	subl	%r9d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	removeStones, .-removeStones
	.bss
	.align	32
par947:
	.zero	4004
	.section	.note.GNU-stack,"",@progbits