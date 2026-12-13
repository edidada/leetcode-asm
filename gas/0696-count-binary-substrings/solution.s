	.text
	.globl	countBinarySubstrings
	.type	countBinarySubstrings, @function
countBinarySubstrings:
	xorl	%eax, %eax
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movsbl	(%rdi), %r10d
	testl	%r10d, %r10d
	jz	.L696done
	movl	$1, %r9d
	movl	$1, %ecx
.L696loop:
	movsbl	(%rdi,%rcx), %edx
	testl	%edx, %edx
	jz	.L696end
	cmpl	%r10d, %edx
	jne	.L696new
	incl	%r9d
	jmp	.L696next
.L696new:
	movl	%r8d, %r11d
	cmpl	%r9d, %r11d
	jle	.L696a1
	movl	%r9d, %r11d
.L696a1:
	addl	%r11d, %eax
	movl	%r9d, %r8d
	movl	$1, %r9d
	movl	%edx, %r10d
.L696next:
	incl	%ecx
	jmp	.L696loop
.L696end:
	movl	%r8d, %r11d
	cmpl	%r9d, %r11d
	jle	.L696a2
	movl	%r9d, %r11d
.L696a2:
	addl	%r11d, %eax
.L696done:
	ret
	.size	countBinarySubstrings, .-countBinarySubstrings
	.section	.note.GNU-stack,"",@progbits
