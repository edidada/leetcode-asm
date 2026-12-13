# LeetCode 959. Regions Cut By Slashes
	.text
	.globl regionsBySlashes
regionsBySlashes:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $16, %rsp
	movq %rdi, %r12
	movl %esi, %r13d
	movl %r13d, %r14d
	imull $3, %r14d
	movl %r14d, %eax
	imull %r14d, %eax
	movl %eax, 8(%rsp)
	leaq mark959(%rip), %rdi
	movl %eax, %esi
	call zero959
	xorl %r15d, %r15d
1:	cmpl %r13d, %r15d
	jge 4f
	movq (%r12,%r15,8), %rax
	movq %rax, (%rsp)
	xorl %ebx, %ebx
2:	cmpl %r13d, %ebx
	jge 3f
	movq (%rsp), %rax
	movzbl (%rax,%rbx), %eax
	cmpl $47, %eax
	jne 21f
	# '/'
	leal (%r15,%r15,2), %edx
	imull $3, %ebx, %ecx
	leaq mark959(%rip), %rdi
	movl %r14d, %esi
	movl %edx, %eax
	imull %r14d, %eax
	addl %ecx, %eax
	addl $2, %eax
	movl $1, (%rdi,%rax)
	movl %edx, %eax
	incl %eax
	imull %r14d, %eax
	addl %ecx, %eax
	incl %eax
	movl $1, (%rdi,%rax)
	movl %edx, %eax
	addl $2, %eax
	imull %r14d, %eax
	addl %ecx, %eax
	movl $1, (%rdi,%rax)
	jmp 22f
21:	cmpl $92, %eax
	jne 22f
	leal (%r15,%r15,2), %edx
	imull $3, %ebx, %ecx
	leaq mark959(%rip), %rdi
	movl %edx, %eax
	imull %r14d, %eax
	addl %ecx, %eax
	movl $1, (%rdi,%rax)
	movl %edx, %eax
	incl %eax
	imull %r14d, %eax
	addl %ecx, %eax
	incl %eax
	movl $1, (%rdi,%rax)
	movl %edx, %eax
	addl $2, %eax
	imull %r14d, %eax
	addl %ecx, %eax
	addl $2, %eax
	movl $1, (%rdi,%rax)
22:	incl %ebx
	jmp 2b
3:	incl %r15d
	jmp 1b
4:	xorl %r15d, %r15d
	xorl %ebx, %ebx
5:	cmpl 8(%rsp), %r15d
	jge 8f
	leaq mark959(%rip), %rdi
	movslq %r15d, %rax
	cmpl $0, (%rdi,%rax,4)
	jne 7f
	incl %ebx
	leaq stack959(%rip), %rsi
	xorl %eax, %eax
	movl %r15d, (%rsi)
	movl $1, %ecx
	movl $1, (%rdi,%r15,4)
6:	testl %ecx, %ecx
	jz 7f
	decl %ecx
	movslq %ecx, %rax
	movl (%rsi,%rax,4), %edx
	movl $0, %r12d
	# 四个邻居
	jmp 61f
61:	movl %edx, %eax
	xorl %r8d, %r8d
	movl %r14d, %r9d
	cltd
	idivl %r9d
	movl %eax, %r10d
	movl %edx, %r11d
	# 上
	movl %r10d, %eax
	decl %eax
	js 62f
	movl %eax, %edx
	imull %r14d, %edx
	addl %r11d, %edx
	cmpl $0, (%rdi,%rdx,4)
	jne 62f
	movl $1, (%rdi,%rdx,4)
	movslq %ecx, %rax
	movl %edx, (%rsi,%rax,4)
	incl %ecx
62:	movl %edx, %eax
	jmp 63f
63:	movl %r10d, %eax
	incl %eax
	cmpl %r14d, %eax
	jge 64f
	movl %eax, %edx
	imull %r14d, %edx
	addl %r11d, %edx
	cmpl $0, (%rdi,%rdx,4)
	jne 64f
	movl $1, (%rdi,%rdx,4)
	movslq %ecx, %rax
	movl %edx, (%rsi,%rax,4)
	incl %ecx
64:	movl %r10d, %eax
	imull %r14d, %eax
	movl %r11d, %edx
	decl %edx
	js 65f
	addl %edx, %eax
	cmpl $0, (%rdi,%rax,4)
	jne 65f
	movl $1, (%rdi,%rax,4)
	movslq %ecx, %r9
	movl %eax, (%rsi,%r9,4)
	incl %ecx
65:	movl %r10d, %eax
	imull %r14d, %eax
	addl %r11d, %eax
	incl %eax
	movl %r11d, %edx
	incl %edx
	cmpl %r14d, %edx
	jge 66f
	cmpl $0, (%rdi,%rax,4)
	jne 66f
	movl $1, (%rdi,%rax,4)
	movslq %ecx, %r9
	movl %eax, (%rsi,%r9,4)
	incl %ecx
66:	jmp 6b
7:	incl %r15d
	jmp 5b
8:	movl %ebx, %eax
	addq $16, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret

zero959:
	movslq %esi, %rcx
	xorl %eax, %eax
1:	cmpq %rcx, %rax
	jge 2f
	movl $0, (%rdi,%rax,4)
	incq %rax
	jmp 1b
2:	ret
	.bss
	.align 16
mark959:	.space 32768
stack959:	.space 32768
	.section .note.GNU-stack,"",@progbits