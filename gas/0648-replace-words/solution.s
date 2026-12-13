# LeetCode 648. 单词替换
# char *replaceWords(char **dictionary, int dictionarySize, char *sentence)

	.text
	.globl	replaceWords
replaceWords:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp
	movq	%rdi, %r12
	movl	%esi, %r13d
	movq	%rdx, %r14
	movq	%r14, %rdi
	call	strlen@PLT
	leaq	2(%rax), %rdi
	call	malloc@PLT
	movq	%rax, %r15
	xorl	%ebp, %ebp
	movq	%r14, %rbx
.L648_next:
	movq	%rbx, %r8
.L648_scan:
	movzbl	(%r8), %eax
	testb	%al, %al
	je	.L648_endw
	cmpb	$32, %al
	je	.L648_endw
	incq	%r8
	jmp	.L648_scan
.L648_endw:
	movq	%r8, %r9
	subq	%rbx, %r9
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
.L648_dict:
	cmpl	%r13d, %r11d
	jae	.L648_app
	movq	(%r12,%r11,8), %rdx
	xorl	%ecx, %ecx
.L648_dl:
	movzbl	(%rdx,%rcx), %eax
	testb	%al, %al
	je	.L648_dlend
	incq	%rcx
	jmp	.L648_dl
.L648_dlend:
	cmpq	%r9, %rcx
	ja	.L648_dnext
	testl	%r10d, %r10d
	je	.L648_cmp
	cmpq	%r10, %rcx
	jae	.L648_dnext
.L648_cmp:
	xorl	%eax, %eax
.L648_cmpl:
	cmpq	%rcx, %rax
	jae	.L648_ok
	movb	(%rdx,%rax), %sil
	cmpb	(%rbx,%rax), %sil
	jne	.L648_dnext
	incq	%rax
	jmp	.L648_cmpl
.L648_ok:
	movq	%rcx, %r10
.L648_dnext:
	incl	%r11d
	jmp	.L648_dict
.L648_app:
	movq	%r9, %rcx
	testq	%r10, %r10
	je	.L648_cpy
	movq	%r10, %rcx
.L648_cpy:
	xorl	%eax, %eax
.L648_cpyl:
	cmpq	%rcx, %rax
	jae	.L648_cpyd
	movb	(%rbx,%rax), %sil
	movb	%sil, (%r15,%rbp)
	incq	%rbp
	incq	%rax
	jmp	.L648_cpyl
.L648_cpyd:
	cmpb	$0, (%r8)
	je	.L648_fin
	movb	$32, (%r15,%rbp)
	incq	%rbp
	leaq	1(%r8), %rbx
	jmp	.L648_next
.L648_fin:
	movb	$0, (%r15,%rbp)
	movq	%r15, %rax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret

	.section .note.GNU-stack,"",@progbits