	.text
	.globl	longestWord
	.type	longestWord, @function
longestWord:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	empty720(%rip), %r14
	xorl	%r15d, %r15d
	xorl	%r8d, %r8d
.L720wl:
	cmpl	%r13d, %r8d
	jge	.L720wld
	movslq	%r8d, %rax
	movq	(%r12,%rax,8), %r10
	xorl	%r11d, %r11d
.L720ll:
	cmpb	$0, (%r10,%r11)
	je	.L720lld
	incl	%r11d
	jmp	.L720ll
.L720lld:
	cmpl	%r15d, %r11d
	jl	.L720next
	jne	.L720chk
	testq	%r14, %r14
	je	.L720chk
	xorl	%ecx, %ecx
.L720cmpl:
	cmpl	%r11d, %ecx
	jge	.L720next
	movslq	%ecx, %rax
	movb	(%r10,%rax), %bl
	movb	(%r14,%rax), %dl
	cmpb	%dl, %bl
	jb	.L720chk
	ja	.L720next
	incl	%ecx
	jmp	.L720cmpl
.L720chk:
	movl	$1, %r9d
.L720pl:
	cmpl	%r11d, %r9d
	jge	.L720ok
	xorl	%ebp, %ebp
.L720jl:
	cmpl	%r13d, %ebp
	jge	.L720next
	movslq	%ebp, %rax
	movq	(%r12,%rax,8), %rdx
	xorl	%ecx, %ecx
.L720jll:
	cmpb	$0, (%rdx,%rcx)
	je	.L720jlld
	incl	%ecx
	jmp	.L720jll
.L720jlld:
	cmpl	%r9d, %ecx
	jne	.L720jn
	xorl	%ecx, %ecx
.L720cmp:
	cmpl	%r9d, %ecx
	jge	.L720jmatch
	movslq	%ecx, %rax
	movb	(%r10,%rax), %bl
	cmpb	(%rdx,%rax), %bl
	jne	.L720jn
	incl	%ecx
	jmp	.L720cmp
.L720jmatch:
	incl	%r9d
	jmp	.L720pl
.L720jn:
	incl	%ebp
	jmp	.L720jl
.L720ok:
	movq	%r10, %r14
	movl	%r11d, %r15d
.L720next:
	incl	%r8d
	jmp	.L720wl
.L720wld:
	movq	%r14, %rax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	longestWord, .-longestWord
	.section	.rodata
empty720:
	.byte	0
	.section	.note.GNU-stack,"",@progbits