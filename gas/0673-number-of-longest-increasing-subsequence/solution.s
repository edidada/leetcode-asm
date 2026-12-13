	.text
	.globl	findNumberOfLIS
	.type	findNumberOfLIS, @function
findNumberOfLIS:
	testl	%esi, %esi
	jle	.L673zero
	leaq	arr673(%rip), %r10
	xorl	%ecx, %ecx
.L673init:
	cmpl	%esi, %ecx
	jge	.L673dp
	movslq	%ecx, %rax
	movl	$1, (%r10,%rax,8)
	movl	$1, 4(%r10,%rax,8)
	incl	%ecx
	jmp	.L673init
.L673dp:
	movl	$1, %ecx
.L673outer:
	cmpl	%esi, %ecx
	jge	.L673agg
	xorl	%r8d, %r8d
.L673inner:
	cmpl	%ecx, %r8d
	jge	.L673nexti
	movslq	%ecx, %rax
	movslq	%r8d, %r9
	movl	(%rdi,%rax,4), %r11d
	cmpl	(%rdi,%r9,4), %r11d
	jle	.L673nextj
	movl	(%r10,%r9,8), %r11d
	incl	%r11d
	cmpl	(%r10,%rax,8), %r11d
	jl	.L673nextj
	jg	.L673repl
	movl	4(%r10,%r9,8), %r9d
	addl	%r9d, 4(%r10,%rax,8)
	jmp	.L673nextj
.L673repl:
	movl	%r11d, (%r10,%rax,8)
	movl	4(%r10,%r9,8), %r9d
	movl	%r9d, 4(%r10,%rax,8)
.L673nextj:
	incl	%r8d
	jmp	.L673inner
.L673nexti:
	incl	%ecx
	jmp	.L673outer
.L673agg:
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
.L673m1:
	cmpl	%esi, %ecx
	jge	.L673m2s
	movslq	%ecx, %rax
	movl	(%r10,%rax,8), %r9d
	cmpl	%r8d, %r9d
	jle	.L673m1n
	movl	%r9d, %r8d
.L673m1n:
	incl	%ecx
	jmp	.L673m1
.L673m2s:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
.L673m2:
	cmpl	%esi, %ecx
	jge	.L673done
	movslq	%ecx, %r9
	cmpl	%r8d, (%r10,%r9,8)
	jne	.L673m2n
	addl	4(%r10,%r9,8), %eax
.L673m2n:
	incl	%ecx
	jmp	.L673m2
.L673done:
	ret
.L673zero:
	xorl	%eax, %eax
	ret
	.size	findNumberOfLIS, .-findNumberOfLIS
	.bss
	.align	32
arr673:
	.zero	16384
	.section	.note.GNU-stack,"",@progbits