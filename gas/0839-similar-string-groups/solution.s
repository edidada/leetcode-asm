	.text
	.globl	numSimilarGroups
	.type	numSimilarGroups, @function
numSimilarGroups:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	p839(%rip), %rdi
	movl	%r13d, %ecx
.L839zi:
	movl	%ecx, %eax
	decl	%eax
	movl	%eax, (%rdi,%rax,4)
	decl	%ecx
	jne	.L839zi
	xorl	%r8d, %r8d
.L839il:
	cmpl	%r13d, %r8d
	jge	.L839ild
	movl	%r8d, %r9d
	incl	%r9d
.L839jl:
	cmpl	%r13d, %r9d
	jge	.L839jld
	movslq	%r8d, %rax
	movq	(%r12,%rax,8), %r10
	movslq	%r9d, %rcx
	movq	(%r12,%rcx,8), %r11
	xorl	%ecx, %ecx
.L839cm:
	movb	(%r10,%rcx), %al
	cmpb	(%r11,%rcx), %al
	jne	.L839d1
	testb	%al, %al
	je	.L839sim
	incl	%ecx
	jmp	.L839cm
.L839d1:
	incl	%ecx
.L839d1l:
	movb	(%r10,%rcx), %al
	cmpb	(%r11,%rcx), %al
	jne	.L839d2
	testb	%al, %al
	je	.L839next
	incl	%ecx
	jmp	.L839d1l
.L839d2:
	incl	%ecx
.L839d2l:
	movb	(%r10,%rcx), %al
	cmpb	(%r11,%rcx), %al
	jne	.L839next
	testb	%al, %al
	je	.L839sim
	incl	%ecx
	jmp	.L839d2l
.L839sim:
	movslq	%r8d, %rax
	movl	(%rdi,%rax,4), %ecx
.L839fa:
	movslq	%ecx, %rdx
	cmpl	(%rdi,%rdx,4), %ecx
	je	.L839fad
	movl	(%rdi,%rdx,4), %ecx
	jmp	.L839fa
.L839fad:
	movslq	%r9d, %rdx
	movl	(%rdi,%rdx,4), %esi
.L839fb:
	movslq	%esi, %rax
	cmpl	(%rdi,%rax,4), %esi
	je	.L839fbd
	movl	(%rdi,%rax,4), %esi
	jmp	.L839fb
.L839fbd:
	cmpl	%esi, %ecx
	je	.L839next
	movslq	%r9d, %rdx
	movslq	%ecx, %rax
	movl	%eax, (%rdi,%rdx,4)
.L839next:
	incl	%r9d
	jmp	.L839jl
.L839jld:
	incl	%r8d
	jmp	.L839il
.L839ild:
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
.L839cnt:
	cmpl	%r13d, %ecx
	jge	.L839cntd
	movslq	%ecx, %rax
	movl	(%rdi,%rax,4), %eax
	cmpl	%ecx, %eax
	jne	.L839cnn
	incl	%r9d
.L839cnn:
	incl	%ecx
	jmp	.L839cnt
.L839cntd:
	movl	%r9d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	numSimilarGroups, .-numSimilarGroups
	.bss
	.align	32
p839:
	.zero	1208
	.section	.note.GNU-stack,"",@progbits