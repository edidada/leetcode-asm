# LeetCode 898. Bitwise ORs of Subarrays
	.text
	.globl subarrayBitwiseORs
subarrayBitwiseORs:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $16, %rsp
	movq %rdi, %r12
	movl %esi, %r13d
	leaq buf898(%rip), %r14
	xorl %ebx, %ebx
	xorl %r15d, %r15d
1:	cmpl %r13d, %r15d
	jge 4f
	xorl %ecx, %ecx
	movl %r15d, %r8d
2:	cmpl %r13d, %r8d
	jge 3f
	movl (%r12,%r8,4), %eax
	orl %eax, %ecx
	movl %ecx, (%r14,%rbx,4)
	incl %ebx
	incl %r8d
	jmp 2b
3:	incl %r15d
	jmp 1b
4:	movq %r14, %rdi
	movslq %ebx, %rsi
	movl $4, %edx
	leaq cmp898(%rip), %rcx
	call qsort@PLT
	xorl %r15d, %r15d
	xorl %ecx, %ecx
	testl %ebx, %ebx
	jz 9f
	movl $1, %r15d
	movl $1, %ecx
5:	cmpl %ebx, %ecx
	jge 8f
	movl (%r14,%rcx,4), %eax
	movl -4(%r14,%rcx,4), %edx
	cmpl %edx, %eax
	je 6f
	incl %r15d
6:	incl %ecx
	jmp 5b
8:	movl %r15d, %eax
	jmp 10f
9:	xorl %eax, %eax
10:	addq $16, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
cmp898:
	movl (%rdi), %eax
	movl (%rsi), %edx
	subl %edx, %eax
	ret
	.bss
	.align 16
buf898:	.space 2002000
	.section .note.GNU-stack,"",@progbits