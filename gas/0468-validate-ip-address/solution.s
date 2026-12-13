# LeetCode 468. Validate IP Address
# char *validIPAddress(char *queryIP)

	.text
chk4:
	xorl	%ecx, %ecx
.L468p4:
	cmpl	$4, %ecx
	jge	.L468b4
	xorl	%edx, %edx
	xorl	%r8d, %r8d
.L468d4:
	movsbl	(%rdi), %eax
	cmpb	$48, %al
	jb	.L468e4
	cmpb	$57, %al
	ja	.L468e4
	cmpl	$3, %r8d
	jge	.L468b4
	cmpb	$48, %al
	jne	.L468s4
	movsbl	1(%rdi), %eax
	cmpb	$48, %al
	jb	.L468s4
	cmpb	$57, %al
	jbe	.L468b4
.L468s4:
	movsbl	(%rdi), %eax
	subl	$48, %eax
	imull	$10, %edx, %edx
	addl	%eax, %edx
	incl	%r8d
	incq	%rdi
	jmp	.L468d4
.L468e4:
	testl	%r8d, %r8d
	jz	.L468b4
	cmpl	$255, %edx
	ja	.L468b4
	incl	%ecx
	cmpl	$4, %ecx
	jge	.L468t4
	cmpb	$46, (%rdi)
	jne	.L468b4
	incq	%rdi
	jmp	.L468p4
.L468t4:
	cmpb	$0, (%rdi)
	jne	.L468b4
	movl	$1, %eax
	ret
.L468b4:
	xorl	%eax, %eax
	ret

chk6:
	xorl	%ecx, %ecx
.L468p6:
	cmpl	$8, %ecx
	jge	.L468b6
	xorl	%r8d, %r8d
.L468d6:
	movsbl	(%rdi), %eax
	cmpb	$48, %al
	jb	.L468e6
	cmpb	$57, %al
	jbe	.L468ok6
	orb	$0x20, %al
	cmpb	$97, %al
	jb	.L468e6
	cmpb	$102, %al
	ja	.L468e6
.L468ok6:
	cmpl	$4, %r8d
	jge	.L468b6
	incl	%r8d
	incq	%rdi
	jmp	.L468d6
.L468e6:
	testl	%r8d, %r8d
	jz	.L468b6
	incl	%ecx
	cmpl	$8, %ecx
	jge	.L468t6
	cmpb	$58, (%rdi)
	jne	.L468b6
	incq	%rdi
	jmp	.L468p6
.L468t6:
	cmpb	$0, (%rdi)
	jne	.L468b6
	movl	$1, %eax
	ret
.L468b6:
	xorl	%eax, %eax
	ret

	.globl	validIPAddress
	.type	validIPAddress, @function
validIPAddress:
	pushq	%rbx
	movq	%rdi, %rbx
	call	chk4
	testl	%eax, %eax
	jnz	.L468v4
	movq	%rbx, %rdi
	call	chk6
	testl	%eax, %eax
	jnz	.L468v6
	leaq	s468_no(%rip), %rax
	popq	%rbx
	ret
.L468v4:
	leaq	s468_v4(%rip), %rax
	popq	%rbx
	ret
.L468v6:
	leaq	s468_v6(%rip), %rax
	popq	%rbx
	ret
	.size	validIPAddress, .-validIPAddress

	.section	.rodata
s468_v4:
	.asciz	"IPv4"
s468_v6:
	.asciz	"IPv6"
s468_no:
	.asciz	"Neither"