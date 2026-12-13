# LeetCode 649. Dota2 Senate
	.text
	.globl predictPartyVictory
predictPartyVictory:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	movq %rdi, %r12
	leaq buf649(%rip), %rbx
	xorl %r13d, %r13d
	xorl %r14d, %r14d
	xorl %r15d, %r15d
1:	movb (%r12,%r13), %al
	testb %al, %al
	je 2f
	movb %al, (%rbx,%r13)
	cmpb $'R', %al
	jne 3f
	incl %r14d
	jmp 4f
3:	incl %r15d
4:	incl %r13d
	jmp 1b
2:	# 反复扫描：banD 表示 R 已积攒的禁言权，banR 表示 D 已积攒的
	xorl %r8d, %r8d
	xorl %r9d, %r9d
5:	xorl %ecx, %ecx
6:	cmpl %r13d, %ecx
	jge 10f
	movb (%rbx,%rcx), %al
	cmpb $'R', %al
	je 7f
	cmpb $'D', %al
	je 8f
9:	incl %ecx
	jmp 6b
7:	testl %r9d, %r9d
	jz 71f
	decl %r9d
	movb $'X', (%rbx,%rcx)
	decl %r14d
	jmp 9b
71:	incl %r8d
	jmp 9b
8:	testl %r8d, %r8d
	jz 81f
	decl %r8d
	movb $'X', (%rbx,%rcx)
	decl %r15d
	jmp 9b
81:	incl %r9d
	jmp 9b
10:	testl %r14d, %r14d
	jz 11f
	testl %r15d, %r15d
	jz 12f
	jmp 5b
11:	leaq msg_d649(%rip), %rax
	jmp 13f
12:	leaq msg_r649(%rip), %rax
13:	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret

	.section .rodata
msg_r649:	.asciz "Radiant"
msg_d649:	.asciz "Dire"
	.bss
	.align 16
buf649:	.space 10001
	.section .note.GNU-stack,"",@progbits