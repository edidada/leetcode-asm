# LeetCode 447. Number of Boomerangs
# int numberOfBoomerangs(int **points, int pointsSize, int *pointsColSize)

	.text
	.globl	numberOfBoomerangs
	.type	numberOfBoomerangs, @function
numberOfBoomerangs:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	d447(%rip), %r14

	xorl	%r15d, %r15d
	xorl	%ebx, %ebx
.L447o:
	cmpl	%r13d, %ebx
	jge	.L447done
	movslq	%ebx, %rax
	movq	(%r12,%rax,8), %r8
	movslq	(%r8), %rbp
	movslq	4(%r8), %r9
	xorl	%ecx, %ecx
	xorl	%edx, %edx
.L447i:
	cmpl	%r13d, %edx
	jge	.L447id
	cmpl	%ebx, %edx
	je	.L447in
	movslq	%edx, %rax
	movq	(%r12,%rax,8), %r10
	movslq	(%r10), %r11
	subq	%rbp, %r11
	imulq	%r11, %r11
	movslq	4(%r10), %r10
	subq	%r9, %r10
	imulq	%r10, %r10
	addq	%r10, %r11
	movslq	%ecx, %rax
	movq	%r11, (%r14,%rax,8)
	incl	%ecx
.L447in:
	incl	%edx
	jmp	.L447i
.L447id:
	movl	$1, %edx
.L447si:
	cmpl	%ecx, %edx
	jge	.L447sd
	movslq	%edx, %rax
	movq	(%r14,%rax,8), %r8
	movl	%edx, %r9d
	decl	%r9d
.L447sj:
	cmpl	$0, %r9d
	jl	.L447sp
	movslq	%r9d, %rax
	movq	(%r14,%rax,8), %r10
	cmpq	%r8, %r10
	jle	.L447sp
	movq	%r10, 8(%r14,%rax,8)
	decl	%r9d
	jmp	.L447sj
.L447sp:
	movslq	%r9d, %rax
	movq	%r8, 8(%r14,%rax,8)
	incl	%edx
	jmp	.L447si
.L447sd:
	xorl	%edx, %edx
.L447r:
	cmpl	%ecx, %edx
	jge	.L447rd
	movslq	%edx, %rax
	movq	(%r14,%rax,8), %r8
	movl	%edx, %r9d
.L447c:
	cmpl	%ecx, %r9d
	jge	.L447cd
	movslq	%r9d, %rax
	cmpq	%r8, (%r14,%rax,8)
	jne	.L447cd
	incl	%r9d
	jmp	.L447c
.L447cd:
	movl	%r9d, %eax
	subl	%edx, %eax
	imull	%eax, %eax
	subl	%r9d, %eax
	addl	%edx, %eax
	addl	%eax, %r15d
	movl	%r9d, %edx
	jmp	.L447r
.L447rd:
	incl	%ebx
	jmp	.L447o
.L447done:
	movl	%r15d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	numberOfBoomerangs, .-numberOfBoomerangs

	.bss
	.align	4
d447:
	.zero	4040