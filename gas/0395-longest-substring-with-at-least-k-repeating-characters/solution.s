# 395. Longest Substring with At Least K Repeating Characters
# int longestSubstring(char *s, int k)
# 分治：统计字符频次，用频次 < k 的字符切分，段内递归。
	.text
	.globl	longestSubstring
.L395_rec:                       # rdi=s, esi=start, edx=end, ecx=k -> eax
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$128, %rsp
	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	%edx, %r14d
	movl	%ecx, %r15d
	xorl	%ebx, %ebx
	movl	%r14d, %eax
	subl	%r13d, %eax
	testl	%eax, %eax
	jle	.L395_ret
	cmpl	$1, %r15d
	jg	.L395_go
	jmp	.L395_ret
.L395_go:
	leaq	(%rsp), %rdi
	xorl	%eax, %eax
	movl	$13, %ecx
	rep stosq
	movl	%r13d, %ecx
.L395_c:
	cmpl	%r14d, %ecx
	jge	.L395_cd
	movslq	%ecx, %rax
	movzbl	(%r12,%rax), %edx
	subl	$97, %edx
	incl	(%rsp,%rdx,4)
	incl	%ecx
	jmp	.L395_c
.L395_cd:
	xorl	%ecx, %ecx
.L395_chk:
	cmpl	$26, %ecx
	jge	.L395_allgood
	movslq	%ecx, %rax
	movl	(%rsp,%rax,4), %edx
	testl	%edx, %edx
	jz	.L395_chkn
	cmpl	%r15d, %edx
	jl	.L395_split
.L395_chkn:
	incl	%ecx
	jmp	.L395_chk
.L395_allgood:
	movl	%r14d, %eax
	subl	%r13d, %eax
	jmp	.L395_ret
.L395_split:
	movl	%r13d, %eax
	movl	%eax, 104(%rsp)
	movl	%r13d, %ecx
.L395_s:
	cmpl	%r14d, %ecx
	jge	.L395_tail
	movl	%ecx, 108(%rsp)
	movslq	%ecx, %rax
	movzbl	(%r12,%rax), %edx
	subl	$97, %edx
	movl	(%rsp,%rdx,4), %edx
	cmpl	%r15d, %edx
	jge	.L395_next
	movl	104(%rsp), %esi
	cmpl	%ecx, %esi
	jge	.L395_set
	movq	%r12, %rdi
	movl	%ecx, %edx
	movl	%r15d, %ecx
	call	.L395_rec
	cmpl	%ebx, %eax
	jle	.L395_set
	movl	%eax, %ebx
.L395_set:
	movl	108(%rsp), %ecx
	leal	1(%rcx), %eax
	movl	%eax, 104(%rsp)
.L395_next:
	movl	108(%rsp), %ecx
	incl	%ecx
	jmp	.L395_s
.L395_tail:
	movl	104(%rsp), %esi
	cmpl	%r14d, %esi
	jge	.L395_ret
	movq	%r12, %rdi
	movl	%r14d, %edx
	movl	%r15d, %ecx
	call	.L395_rec
	cmpl	%ebx, %eax
	jle	.L395_ret
	movl	%eax, %ebx
.L395_ret:
	movl	%ebx, %eax
	addq	$128, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
longestSubstring:
	pushq	%rbx
	movl	%esi, %ecx
	movq	%rdi, %rbx
	xorq	%rax, %rax
.L395_sl:
	cmpb	$0, (%rbx,%rax)
	je	.L395_sld
	incq	%rax
	jmp	.L395_sl
.L395_sld:
	cmpl	$1, %ecx
	jg	.L395_call
	popq	%rbx
	ret
.L395_call:
	movl	%eax, %edx
	xorl	%esi, %esi
	movq	%rbx, %rdi
	call	.L395_rec
	popq	%rbx
	ret
	.section .note.GNU-stack,"",@progbits