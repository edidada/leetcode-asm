# LeetCode 624. 数组列表中的最大距离
# int maxDistance(int **arrays, int arraysSize, int *arraysColSize)

	.text
	.globl	maxDistance
maxDistance:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rsi, %rbp
	movq	%rdi, %r15
	movq	%rdx, %r14
	movl	$2147483647, %r8d
	movq	$-1, %r9
	movl	$2147483647, %r10d
	movl	$-2147483648, %r11d
	movq	$-1, %r12
	movl	$-2147483648, %r13d
	xorl	%esi, %esi
.L624_loop:
	cmpq	%rbp, %rsi
	jae	.L624_calc
	movq	(%r15,%rsi,8), %rax
	movl	(%rax), %ecx
	cmpl	%r8d, %ecx
	jge	.L624_nomin
	movl	%r8d, %r10d
	movl	%ecx, %r8d
	movq	%rsi, %r9
	jmp	.L624_maxs
.L624_nomin:
	cmpl	%r10d, %ecx
	jge	.L624_maxs
	movl	%ecx, %r10d
.L624_maxs:
	movl	(%r14,%rsi,4), %edx
	decq	%rdx
	movl	(%rax,%rdx,4), %ecx
	cmpl	%r11d, %ecx
	jle	.L624_nomax
	movl	%r11d, %r13d
	movl	%ecx, %r11d
	movq	%rsi, %r12
	jmp	.L624_next
.L624_nomax:
	cmpl	%r13d, %ecx
	jle	.L624_next
	movl	%ecx, %r13d
.L624_next:
	incq	%rsi
	jmp	.L624_loop
.L624_calc:
	movl	%r11d, %eax
	subl	%r8d, %eax
	cmpq	%r9, %r12
	jne	.L624_done
	movl	%r11d, %ecx
	subl	%r10d, %ecx
	movl	%r13d, %edx
	subl	%r8d, %edx
	cmpl	%edx, %ecx
	jge	.L624_useE
	movl	%edx, %eax
	jmp	.L624_done
.L624_useE:
	movl	%ecx, %eax
.L624_done:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret

	.section .note.GNU-stack,"",@progbits