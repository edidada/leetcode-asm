# LeetCode 833. Find And Replace in String
	.text
	.globl findReplaceString
findReplaceString:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $8, %rsp
	movq %rdi, s833(%rip)
	movq %rsi, ind833(%rip)
	movl %edx, n833(%rip)
	movq %rcx, src833(%rip)
	movq %r9, tgt833(%rip)
	xorl %r13d, %r13d
	xorl %r14d, %r14d
1:	movq s833(%rip), %rax
	movslq %r13d, %rcx
	movzbl (%rax,%rcx), %eax
	testl %eax, %eax
	jz 6f
	xorl %r15d, %r15d
2:	cmpl n833(%rip), %r15d
	jge 5f
	movq ind833(%rip), %rax
	movslq %r15d, %rcx
	cmpl (%rax,%rcx,4), %r13d
	jne 4f
	movq src833(%rip), %rax
	movq (%rax,%rcx,8), %rdi
	call strlen@PLT
	movq %rax, %rbx
	movq s833(%rip), %rdi
	movslq %r13d, %rcx
	addq %rcx, %rdi
	movq src833(%rip), %rax
	movslq %r15d, %rcx
	movq (%rax,%rcx,8), %rsi
	movq %rbx, %rdx
	call strncmp@PLT
	testl %eax, %eax
	jnz 4f
	movq tgt833(%rip), %rax
	movslq %r15d, %rcx
	movq (%rax,%rcx,8), %rdi
	call strlen@PLT
	movq %rax, 32(%rsp)
	movq tgt833(%rip), %rax
	movslq %r15d, %rcx
	movq (%rax,%rcx,8), %rsi
	leaq out833(%rip), %rdi
	movslq %r14d, %rcx
	addq %rcx, %rdi
	movq 32(%rsp), %rdx
	call memcpy@PLT
	movl 32(%rsp), %eax
	addl %eax, %r14d
	addl %ebx, %r13d
	jmp 1b
4:	incl %r15d
	jmp 2b
5:	leaq out833(%rip), %rax
	movslq %r14d, %rcx
	movq s833(%rip), %rdx
	movslq %r13d, %rsi
	movzbl (%rdx,%rsi), %edx
	movb %dl, (%rax,%rcx)
	incl %r14d
	incl %r13d
	jmp 1b
6:	leaq out833(%rip), %rax
	movslq %r14d, %rcx
	movb $0, (%rax,%rcx)
	leaq out833(%rip), %rax
	addq $8, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
	.bss
	.align 8
s833:	.space 8
ind833:	.space 8
src833:	.space 8
tgt833:	.space 8
	.align 4
n833:	.space 4
	.align 16
out833:	.space 4096
	.section .note.GNU-stack,"",@progbits