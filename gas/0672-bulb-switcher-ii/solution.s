# LeetCode 672. Bulb Switcher II
	.text
	.globl flipLights
flipLights:
	testl %esi, %esi
	jz 9f
	cmpl $1, %edi
	jle 8f
	cmpl $2, %edi
	je 5f
	cmpl $1, %esi
	je 3f
	cmpl $2, %esi
	je 4f
	movl $8, %eax
	ret
3:	movl $4, %eax
	ret
4:	movl $7, %eax
	ret
5:	cmpl $1, %esi
	je 6f
	movl $4, %eax
	ret
6:	movl $3, %eax
	ret
8:	movl $2, %eax
	ret
9:	movl $1, %eax
	ret
	.section .note.GNU-stack,"",@progbits