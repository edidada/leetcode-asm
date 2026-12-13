# LeetCode 670. Maximum Swap
	.text
	.globl maximumSwap
maximumSwap:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $48, %rsp
	movl %edi, %r12d
	# 拆数字到 (%rsp)..，r13d = 位数
	xorl %r13d, %r13d
	movl %r12d, %eax
	movl $10, %ecx
1:	testl %eax, %eax
	jz 2f
	cltd
	idivl %ecx
	movl %edx, (%rsp,%r13,4)
	incl %r13d
	jmp 1b
2:	# 反转
	xorl %ecx, %ecx
	movl %r13d, %edx
	decl %edx
3:	cmpl %edx, %ecx
	jge 4f
	movl (%rsp,%rcx,4), %eax
	movl (%rsp,%rdx,4), %r8d
	movl %r8d, (%rsp,%rcx,4)
	movl %eax, (%rsp,%rdx,4)
	incl %ecx
	decl %edx
	jmp 3b
4:	# last[10] 放在 40(%rsp)
	movl $0, %eax
5:	cmpl $10, %eax
	jge 6f
	movl $-1, 40(%rsp,%rax,4)
	incl %eax
	jmp 5b
6:	xorl %ecx, %ecx
7:	cmpl %r13d, %ecx
	jge 8f
	movl (%rsp,%rcx,4), %eax
	movl %ecx, 40(%rsp,%rax,4)
	incl %ecx
	jmp 7b
8:	xorl %ecx, %ecx
9:	cmpl %r13d, %ecx
	jge 13f
	movl (%rsp,%rcx,4), %r8d
	movl $9, %r9d
10:	cmpl %r8d, %r9d
	jle 12f
	movl 40(%rsp,%r9,4), %eax
	cmpl %ecx, %eax
	jle 11f
	# 交换 rcx 与 rax
	movl %r8d, (%rsp,%rax,4)
	movl %r9d, (%rsp,%rcx,4)
	jmp 13f
11:	decl %r9d
	jmp 10b
12:	incl %ecx
	jmp 9b
13:	# 重组
	xorl %eax, %eax
	xorl %ecx, %ecx
14:	cmpl %r13d, %ecx
	jge 15f
	imull $10, %eax, %eax
	addl (%rsp,%rcx,4), %eax
	incl %ecx
	jmp 14b
15:	addq $48, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
	.section .note.GNU-stack,"",@progbits