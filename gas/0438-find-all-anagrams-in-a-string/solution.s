# 438. Find All Anagrams in a String
# int *findAnagrams(char *s, char *p, int *returnSize)
# 定长滑动窗口 + 26 字母计数。
	.text
	.globl	findAnagrams
	.type	findAnagrams, @function
findAnagrams:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movq	%rsi, %r13
	movq	%rdx, %r14
	xorl	%ecx, %ecx
.L438_plen:
	cmpb	$0, (%r13,%rcx)
	je	.L438_plend
	incl	%ecx
	jmp	.L438_plen
.L438_plend:
	movl	%ecx, %r15d
	xorl	%edx, %edx
.L438_slen:
	cmpb	$0, (%r12,%rdx)
	je	.L438_slend
	incl	%edx
	jmp	.L438_slen
.L438_slend:
	movl	%edx, %ebp
	leaq	cnt438(%rip), %rbx
	xorl	%ecx, %ecx
.L438_z:
	cmpl	$26, %ecx
	jge	.L438_zdone
	movl	$0, (%rbx,%rcx,4)
	incl	%ecx
	jmp	.L438_z
.L438_zdone:
	xorl	%ecx, %ecx
.L438_pc:
	cmpl	%r15d, %ecx
	jge	.L438_pcdone
	movzbl	(%r13,%rcx), %eax
	subl	$97, %eax
	incl	(%rbx,%rax,4)
	incl	%ecx
	jmp	.L438_pc
.L438_pcdone:
	testl	%r15d, %r15d
	jz	.L438_empty
	cmpl	%r15d, %ebp
	jl	.L438_empty
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
.L438_m0:
	cmpl	$26, %ecx
	jge	.L438_m0done
	cmpl	$0, (%rbx,%rcx,4)
	jne	.L438_m0n
	incl	%r8d
.L438_m0n:
	incl	%ecx
	jmp	.L438_m0
.L438_m0done:
	xorl	%r9d, %r9d
	xorl	%r10d, %r10d
	leaq	out438(%rip), %r11
.L438_w:
	cmpl	%ebp, %r9d
	jge	.L438_wdone
	movzbl	(%r12,%r9), %eax
	subl	$97, %eax
	movl	(%rbx,%rax,4), %edx
	cmpl	$0, %edx
	jne	.L438_addnz
	decl	%r8d
.L438_addnz:
	decl	%edx
	movl	%edx, (%rbx,%rax,4)
	cmpl	$0, %edx
	jne	.L438_adddone
	incl	%r8d
.L438_adddone:
	movl	%r9d, %ecx
	subl	%r15d, %ecx
	js	.L438_check
	movzbl	(%r12,%rcx), %eax
	subl	$97, %eax
	movl	(%rbx,%rax,4), %edx
	cmpl	$0, %edx
	jne	.L438_remnz
	decl	%r8d
.L438_remnz:
	incl	%edx
	movl	%edx, (%rbx,%rax,4)
	cmpl	$0, %edx
	jne	.L438_check
	incl	%r8d
.L438_check:
	cmpl	$26, %r8d
	jne	.L438_wnext
	movl	%r9d, %eax
	subl	%r15d, %eax
	incl	%eax
	movl	%eax, (%r11,%r10,4)
	incl	%r10d
.L438_wnext:
	incl	%r9d
	jmp	.L438_w
.L438_wdone:
	movl	%r10d, (%r14)
	movq	%r11, %rax
	jmp	.L438_ep
.L438_empty:
	movl	$0, (%r14)
	leaq	out438(%rip), %rax
.L438_ep:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findAnagrams, .-findAnagrams
	.bss
	.align 4
cnt438:
	.space	104
out438:
	.space	400020
	.section .note.GNU-stack,"",@progbits