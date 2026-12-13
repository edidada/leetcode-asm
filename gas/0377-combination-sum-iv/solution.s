# 377. Combination Sum IV
	.text
	.globl	combinationSum4
	.type	combinationSum4, @function
combinationSum4:
	leaq	dp377(%rip), %r8
	movl	%edx, %eax
	xorl	%r9d, %r9d
.L377z:
	cmpl	%eax, %r9d
	jg	.L377zd
	movl	$0, (%r8,%r9,4)
	incl	%r9d
	jmp	.L377z
.L377zd:
	movl	$1, (%r8)
	movl	$1, %r9d
.L377outer:
	cmpl	%edx, %r9d
	jg	.L377done
	xorl	%ecx, %ecx
.L377inner:
	cmpl	%esi, %ecx
	jge	.L377nexti
	movslq	%ecx, %r10
	movl	(%rdi,%r10,4), %r11d
	cmpl	%r9d, %r11d
	jg	.L377nextj
	movl	%r9d, %r10d
	subl	%r11d, %r10d
	movslq	%r10d, %r10
	movl	(%r8,%r10,4), %eax
	movslq	%r9d, %r10
	addl	%eax, (%r8,%r10,4)
.L377nextj:
	incl	%ecx
	jmp	.L377inner
.L377nexti:
	incl	%r9d
	jmp	.L377outer
.L377done:
	movslq	%edx, %rdx
	movl	(%r8,%rdx,4), %eax
	ret
	.size	combinationSum4, .-combinationSum4
	.bss
	.align	4
dp377:	.zero	4004