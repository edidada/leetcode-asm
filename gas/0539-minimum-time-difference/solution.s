# LeetCode 539. Minimum Time Difference
# int findMinDifference(char **timePoints, int timePointsSize)

	.text
cmp539:
	movl	(%rdi), %eax
	subl	(%rsi), %eax
	ret

	.globl	findMinDifference
	.type	findMinDifference, @function
findMinDifference:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp

	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	t539(%rip), %r14
	xorl	%ebx, %ebx
.L539parse:
	cmpl	%r13d, %ebx
	jge	.L539parsed
	movslq	%ebx, %rax
	movq	(%r12,%rax,8), %rdx
	movsbl	(%rdx), %eax
	subl	$48, %eax
	imull	$10, %eax, %eax
	movsbl	1(%rdx), %ecx
	subl	$48, %ecx
	addl	%ecx, %eax
	imull	$60, %eax, %eax
	movsbl	3(%rdx), %ecx
	subl	$48, %ecx
	imull	$10, %ecx, %ecx
	movsbl	4(%rdx), %r8d
	subl	$48, %r8d
	addl	%r8d, %ecx
	addl	%ecx, %eax
	movslq	%ebx, %rdx
	movl	%eax, (%r14,%rdx,4)
	incl	%ebx
	jmp	.L539parse
.L539parsed:
	movq	%r14, %rdi
	movslq	%r13d, %rsi
	movl	$4, %edx
	leaq	cmp539(%rip), %rcx
	call	qsort@PLT

	movl	%r13d, %eax
	decl	%eax
	movslq	%eax, %rax
	movl	(%r14,%rax,4), %ecx
	subl	(%r14), %ecx
	movl	$1440, %r15d
	subl	%ecx, %r15d
	movl	$1, %ebp
.L539loop:
	cmpl	%r13d, %ebp
	jge	.L539done
	movslq	%ebp, %rax
	movl	(%r14,%rax,4), %ecx
	leal	-1(%rbp), %eax
	movslq	%eax, %rax
	subl	(%r14,%rax,4), %ecx
	cmpl	%r15d, %ecx
	jge	.L539next
	movl	%ecx, %r15d
.L539next:
	incl	%ebp
	jmp	.L539loop
.L539done:
	movl	%r15d, %eax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findMinDifference, .-findMinDifference

	.bss
	.align	4
t539:
	.zero	40004