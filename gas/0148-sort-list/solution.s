	.text
	.globl	sortList
	.type	sortList, @function
sortList:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	leaq	a148(%rip), %r13
	xorl	%ecx, %ecx
	movq	%rdi, %rax
.L148collect:
	testq	%rax, %rax
	je	.L148cdone
	movl	(%rax), %edx
	movl	%edx, (%r13,%rcx,4)
	incl	%ecx
	movq	8(%rax), %rax
	jmp	.L148collect
.L148cdone:
	movl	%ecx, %r14d
	movl	$1, %ebx
.L148outer:
	cmpl	%r14d, %ebx
	jge	.L148sorted
	xorl	%ebp, %ebp
.L148looplo:
	cmpl	%r14d, %ebp
	jge	.L148nextwidth
	leal	(%rbp,%rbx), %eax
	cmpl	%r14d, %eax
	jle	.L148midok
	movl	%r14d, %eax
.L148midok:
	movl	%eax, %r8d
	leal	(%rbp,%rbx,2), %eax
	cmpl	%r14d, %eax
	jle	.L148hiok
	movl	%r14d, %eax
.L148hiok:
	movl	%eax, %r9d
	movl	%ebp, %r10d
	movl	%r8d, %r11d
	movl	%ebp, %ecx
.L148merge:
	cmpl	%r8d, %r10d
	jge	.L148takejonly
	cmpl	%r9d, %r11d
	jge	.L148takeionly
	movl	(%r13,%r10,4), %eax
	movl	(%r13,%r11,4), %edx
	cmpl	%edx, %eax
	jg	.L148takej
	leaq	tmp148(%rip), %rsi
	movl	%eax, (%rsi,%rcx,4)
	incl	%r10d
	incl	%ecx
	jmp	.L148merge
.L148takej:
	leaq	tmp148(%rip), %rsi
	movl	%edx, (%rsi,%rcx,4)
	incl	%r11d
	incl	%ecx
	jmp	.L148merge
.L148takeionly:
	cmpl	%r8d, %r10d
	jge	.L148copydone
	movl	(%r13,%r10,4), %eax
	leaq	tmp148(%rip), %rsi
	movl	%eax, (%rsi,%rcx,4)
	incl	%r10d
	incl	%ecx
	jmp	.L148takeionly
.L148takejonly:
	cmpl	%r9d, %r11d
	jge	.L148copydone
	movl	(%r13,%r11,4), %eax
	leaq	tmp148(%rip), %rsi
	movl	%eax, (%rsi,%rcx,4)
	incl	%r11d
	incl	%ecx
	jmp	.L148takejonly
.L148copydone:
	movl	%ebp, %ecx
	leaq	tmp148(%rip), %rsi
.L148cp:
	cmpl	%r9d, %ecx
	jge	.L148cpdone
	movl	(%rsi,%rcx,4), %eax
	movl	%eax, (%r13,%rcx,4)
	incl	%ecx
	jmp	.L148cp
.L148cpdone:
	leal	(%rbp,%rbx,2), %ebp
	jmp	.L148looplo
.L148nextwidth:
	shll	$1, %ebx
	jmp	.L148outer
.L148sorted:
	movq	%r12, %rax
	xorl	%ecx, %ecx
.L148wb:
	testq	%rax, %rax
	je	.L148done
	movl	(%r13,%rcx,4), %edx
	movl	%edx, (%rax)
	incl	%ecx
	movq	8(%rax), %rax
	jmp	.L148wb
.L148done:
	movq	%r12, %rax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	sortList, .-sortList
	.bss
	.align	32
a148:
	.zero	200020
tmp148:
	.zero	200020
	.section	.note.GNU-stack,"",@progbits