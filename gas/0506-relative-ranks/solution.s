# LeetCode 506. Relative Ranks
# char **findRelativeRanks(int *score, int scoreSize, int *returnSize)

	.text
cmp506:
	movl	(%rdi), %eax
	movl	(%rsi), %edx
	movq	sf506(%rip), %rcx
	movslq	%eax, %r8
	movslq	%edx, %r9
	movl	(%rcx,%r8,4), %r8d
	movl	(%rcx,%r9,4), %r9d
	movl	%r9d, %eax
	subl	%r8d, %eax
	ret

mk506:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	movl	%edi, %r12d
	movl	$12, %edi
	call	malloc@PLT
	movq	%rax, %r13
	movl	%r12d, %eax
	movl	$10, %ecx
	xorl	%ebx, %ebx
.L506dig:
	xorl	%edx, %edx
	divl	%ecx
	addb	$48, %dl
	movslq	%ebx, %r8
	movb	%dl, (%r13,%r8)
	incl	%ebx
	testl	%eax, %eax
	jnz	.L506dig
	xorl	%ecx, %ecx
	leal	-1(%rbx), %edx
.L506rev:
	cmpl	%edx, %ecx
	jge	.L506revd
	movslq	%ecx, %r8
	movslq	%edx, %r9
	movb	(%r13,%r8), %al
	movb	(%r13,%r9), %r10b
	movb	%r10b, (%r13,%r8)
	movb	%al, (%r13,%r9)
	incl	%ecx
	decl	%edx
	jmp	.L506rev
.L506revd:
	movslq	%ebx, %r8
	movb	$0, (%r13,%r8)
	movq	%r13, %rax
	popq	%r13
	popq	%r12
	popq	%rbx
	ret

	.globl	findRelativeRanks
	.type	findRelativeRanks, @function
findRelativeRanks:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp

	movq	%rdi, %r12
	movl	%esi, %r13d
	movq	%rdx, (%rsp)
	movq	%rdi, sf506(%rip)

	movslq	%r13d, %rdi
	shlq	$2, %rdi
	call	malloc@PLT
	movq	%rax, %r14
	xorl	%ecx, %ecx
.L506init:
	cmpl	%r13d, %ecx
	jge	.L506initd
	movslq	%ecx, %rax
	movl	%ecx, (%r14,%rax,4)
	incl	%ecx
	jmp	.L506init
.L506initd:
	movq	%r14, %rdi
	movslq	%r13d, %rsi
	movl	$4, %edx
	leaq	cmp506(%rip), %rcx
	call	qsort@PLT

	movslq	%r13d, %rdi
	shlq	$3, %rdi
	call	malloc@PLT
	movq	%rax, %r15
	movq	(%rsp), %rax
	movl	%r13d, (%rax)

	xorl	%ebx, %ebx
.L506loop:
	cmpl	%r13d, %ebx
	jge	.L506done
	movslq	%ebx, %rax
	movl	(%r14,%rax,4), %ebp
	testl	%ebx, %ebx
	jnz	.L506c1
	leaq	m506_g(%rip), %rax
	jmp	.L506store
.L506c1:
	cmpl	$1, %ebx
	jne	.L506c2
	leaq	m506_s(%rip), %rax
	jmp	.L506store
.L506c2:
	cmpl	$2, %ebx
	jne	.L506c3
	leaq	m506_b(%rip), %rax
	jmp	.L506store
.L506c3:
	leal	1(%rbx), %edi
	call	mk506
.L506store:
	movslq	%ebp, %rcx
	movq	%rax, (%r15,%rcx,8)
	incl	%ebx
	jmp	.L506loop
.L506done:
	movq	%r15, %rax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findRelativeRanks, .-findRelativeRanks

	.section	.rodata
m506_g:
	.asciz	"Gold Medal"
m506_s:
	.asciz	"Silver Medal"
m506_b:
	.asciz	"Bronze Medal"

	.bss
	.align	8
sf506:
	.zero	8