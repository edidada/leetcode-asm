# LeetCode 520. Detect Capital
# bool detectCapitalUse(char *word)

	.text
	.globl	detectCapitalUse
	.type	detectCapitalUse, @function
detectCapitalUse:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	xorl	%r8d, %r8d
.L520loop:
	movsbl	(%rdi,%rcx), %edx
	testl	%edx, %edx
	jz	.L520done
	cmpb	$65, %dl
	jb	.L520next
	cmpb	$90, %dl
	ja	.L520next
	incl	%eax
	testl	%ecx, %ecx
	jnz	.L520next
	movl	$1, %r8d
.L520next:
	incl	%ecx
	jmp	.L520loop
.L520done:
	testl	%eax, %eax
	jz	.L520yes
	cmpl	%ecx, %eax
	je	.L520yes
	cmpl	$1, %eax
	jne	.L520no
	testl	%r8d, %r8d
	jz	.L520no
.L520yes:
	movl	$1, %eax
	ret
.L520no:
	xorl	%eax, %eax
	ret
	.size	detectCapitalUse, .-detectCapitalUse