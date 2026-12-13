# 376. Wiggle Subsequence
	.text
	.globl	wiggleMaxLength
	.type	wiggleMaxLength, @function
wiggleMaxLength:
	movl	$1, %eax
	cmpl	$2, %esi
	jl	.L376ret
	movl	$1, %eax
	movl	$1, %edx
	movl	$1, %ecx
.L376loop:
	cmpl	%esi, %ecx
	jge	.L376done
	movl	(%rdi,%rcx,4), %r8d
	movslq	%ecx, %r9
	movl	-4(%rdi,%r9,4), %r10d
	cmpl	%r10d, %r8d
	jle	.L376chkdown
	movl	%edx, %r11d
	incl	%r11d
	movl	%r11d, %eax
	jmp	.L376next
.L376chkdown:
	jge	.L376next
	movl	%eax, %r11d
	incl	%r11d
	movl	%r11d, %edx
.L376next:
	incl	%ecx
	jmp	.L376loop
.L376done:
	cmpl	%edx, %eax
	jge	.L376ret
	movl	%edx, %eax
.L376ret:
	ret
	.size	wiggleMaxLength, .-wiggleMaxLength