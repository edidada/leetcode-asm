# LeetCode 678. Valid Parenthesis String
	.text
	.globl checkValidString
checkValidString:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	movq %rdi, %r12
	xorl %r13d, %r13d
	xorl %r14d, %r14d
1:	movb (%r12), %al
	testb %al, %al
	je 6f
	cmpb $40, %al
	je 2f
	cmpb $41, %al
	je 3f
	# '*'
	testl %r13d, %r13d
	jz 4f
	decl %r13d
4:	incl %r14d
	jmp 5f
2:	incl %r13d
	incl %r14d
	jmp 5f
3:	testl %r13d, %r13d
	jz 31f
	decl %r13d
31:	decl %r14d
	testl %r14d, %r14d
	js 7f
5:	incq %r12
	jmp 1b
6:	testl %r13d, %r13d
	jne 7f
	movl $1, %eax
	jmp 8f
7:	xorl %eax, %eax
8:	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
	.section .note.GNU-stack,"",@progbits