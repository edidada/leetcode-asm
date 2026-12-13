# LeetCode 507. Perfect Number
# bool checkPerfectNumber(int num)

	.text
	.globl	checkPerfectNumber
	.type	checkPerfectNumber, @function
checkPerfectNumber:
	cmpl	$1, %edi
	jle	.L507no
	movl	$1, %esi
	movl	$2, %ecx
.L507loop:
	movl	%ecx, %eax
	imull	%ecx, %eax
	cmpl	%edi, %eax
	jg	.L507end
	movl	%edi, %eax
	xorl	%edx, %edx
	divl	%ecx
	testl	%edx, %edx
	jnz	.L507next
	addl	%ecx, %esi
	cmpl	%ecx, %eax
	je	.L507next
	addl	%eax, %esi
.L507next:
	incl	%ecx
	jmp	.L507loop
.L507end:
	xorl	%eax, %eax
	cmpl	%edi, %esi
	sete	%al
	movzbl	%al, %eax
	ret
.L507no:
	xorl	%eax, %eax
	ret
	.size	checkPerfectNumber, .-checkPerfectNumber