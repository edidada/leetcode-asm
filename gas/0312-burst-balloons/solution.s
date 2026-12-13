# 312. Burst Balloons
	.text
	.globl	maxCoins
	.type	maxCoins, @function
maxCoins:
	pushq	%rbx
	pushq	%rbp
	movl	%esi, %ebx
	testl	%ebx, %ebx
	jz	.L312zero
	leaq	a312(%rip), %r8
	movl	$1, (%r8)
	movslq	%ebx, %rax
	movl	$1, 4(%r8,%rax,4)
	xorl	%ecx, %ecx
.L312cp:
	cmpl	%ebx, %ecx
	jge	.L312cpd
	movslq	%ecx, %r9
	movl	(%rdi,%r9,4), %edx
	movl	%edx, 4(%r8,%r9,4)
	incl	%ecx
	jmp	.L312cp
.L312cpd:
	leaq	dp312(%rip), %r11
	movl	$1, %ecx
.L312len:
	cmpl	%ebx, %ecx
	jg	.L312done
	movl	$1, %r9d
.L312ii:
	movl	%ebx, %eax
	subl	%ecx, %eax
	incl	%eax
	cmpl	%eax, %r9d
	jg	.L312lennext
	movl	%r9d, %r10d
	addl	%ecx, %r10d
	decl	%r10d
	xorl	%edx, %edx
	movl	%r9d, %eax
.L312kk:
	cmpl	%r10d, %eax
	jg	.L312kset
	movslq	%r9d, %rsi
	movl	-4(%r8,%rsi,4), %edi
	movslq	%eax, %rsi
	imull	(%r8,%rsi,4), %edi
	movslq	%r10d, %rsi
	imull	4(%r8,%rsi,4), %edi
	movslq	%r9d, %rsi
	imulq	$302, %rsi, %rsi
	movslq	%eax, %rbp
	decq	%rbp
	addq	%rbp, %rsi
	addl	(%r11,%rsi,4), %edi
	movslq	%eax, %rsi
	incq	%rsi
	imulq	$302, %rsi, %rsi
	movslq	%r10d, %rbp
	addq	%rbp, %rsi
	addl	(%r11,%rsi,4), %edi
	cmpl	%edx, %edi
	jle	.L312knext
	movl	%edi, %edx
.L312knext:
	incl	%eax
	jmp	.L312kk
.L312kset:
	movslq	%r9d, %rsi
	imulq	$302, %rsi, %rsi
	movslq	%r10d, %rbp
	addq	%rbp, %rsi
	movl	%edx, (%r11,%rsi,4)
	incl	%r9d
	jmp	.L312ii
.L312lennext:
	incl	%ecx
	jmp	.L312len
.L312done:
	movslq	%ebx, %rsi
	addq	$302, %rsi
	movl	(%r11,%rsi,4), %eax
	popq	%rbp
	popq	%rbx
	ret
.L312zero:
	xorl	%eax, %eax
	popq	%rbp
	popq	%rbx
	ret
	.size	maxCoins, .-maxCoins
	.bss
	.align	4
a312:	.zero	1208
dp312:	.zero	364816