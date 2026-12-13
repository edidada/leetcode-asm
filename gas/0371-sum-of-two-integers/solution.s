# 371. Sum of Two Integers
	.text
	.globl	getSum
	.type	getSum, @function
getSum:
.L371loop:
	movl	%edi, %eax
	andl	%esi, %eax
	shll	$1, %eax
	xorl	%esi, %edi
	movl	%eax, %esi
	testl	%esi, %esi
	jnz	.L371loop
	movl	%edi, %eax
	ret
	.size	getSum, .-getSum