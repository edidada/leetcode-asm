# LeetCode 421. Maximum XOR of Two Numbers in an Array
# int findMaximumXOR(int *nums, int numsSize)

	.text
	.globl	findMaximumXOR
	.type	findMaximumXOR, @function
findMaximumXOR:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	ch0421(%rip), %r14
	leaq	ch1421(%rip), %r15
	movl	%r13d, %eax
	imull	$31, %eax, %eax
	addl	$2, %eax
	xorl	%ecx, %ecx
.L421z:
	cmpl	%eax, %ecx
	jge	.L421zd
	movl	$0, (%r14,%rcx,4)
	movl	$0, (%r15,%rcx,4)
	incl	%ecx
	jmp	.L421z
.L421zd:
	movl	$1, cnt421(%rip)

	xorl	%r9d, %r9d
	xorl	%ebp, %ebp
.L421num:
	cmpl	%r13d, %ebp
	jge	.L421numd
	movslq	%ebp, %rax
	movl	(%r12,%rax,4), %r8d
	testl	%ebp, %ebp
	jz	.L421ins
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
	movl	$30, %ebx
.L421q:
	cmpl	$0, %ebx
	jl	.L421qd
	movl	%ebx, %ecx
	movl	%r8d, %edx
	shrl	%cl, %edx
	andl	$1, %edx
	testl	%edx, %edx
	jz	.L421qw1
	movl	(%r14,%r11,4), %eax
	testl	%eax, %eax
	jz	.L421qt1
	btsl	%ebx, %r10d
	movl	%eax, %r11d
	jmp	.L421qn
.L421qt1:
	movl	(%r15,%r11,4), %r11d
	jmp	.L421qn
.L421qw1:
	movl	(%r15,%r11,4), %eax
	testl	%eax, %eax
	jz	.L421qt0
	btsl	%ebx, %r10d
	movl	%eax, %r11d
	jmp	.L421qn
.L421qt0:
	movl	(%r14,%r11,4), %r11d
.L421qn:
	decl	%ebx
	jmp	.L421q
.L421qd:
	cmpl	%r9d, %r10d
	jle	.L421ins
	movl	%r10d, %r9d
.L421ins:
	xorl	%r11d, %r11d
	movl	$30, %ebx
.L421i:
	cmpl	$0, %ebx
	jl	.L421id
	movl	%ebx, %ecx
	movl	%r8d, %edx
	shrl	%cl, %edx
	andl	$1, %edx
	testl	%edx, %edx
	jz	.L421iz
	movl	(%r15,%r11,4), %eax
	testl	%eax, %eax
	jnz	.L421ih1
	movl	cnt421(%rip), %eax
	incl	cnt421(%rip)
	movl	%eax, (%r15,%r11,4)
.L421ih1:
	movl	%eax, %r11d
	jmp	.L421in
.L421iz:
	movl	(%r14,%r11,4), %eax
	testl	%eax, %eax
	jnz	.L421ih0
	movl	cnt421(%rip), %eax
	incl	cnt421(%rip)
	movl	%eax, (%r14,%r11,4)
.L421ih0:
	movl	%eax, %r11d
.L421in:
	decl	%ebx
	jmp	.L421i
.L421id:
	incl	%ebp
	jmp	.L421num
.L421numd:
	movl	%r9d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findMaximumXOR, .-findMaximumXOR

	.bss
	.align	4
ch0421:
	.zero	2560020
ch1421:
	.zero	2560020
cnt421:
	.zero	4