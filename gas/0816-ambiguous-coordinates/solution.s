# LeetCode 816. Ambiguous Coordinates
	.text
	.globl ambiguousCoordinates
ambiguousCoordinates:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $40, %rsp
	movq %rdi, 0(%rsp)
	movq %rsi, 8(%rsp)
	call strlen@PLT
	subq $2, %rax
	movl %eax, %r13d
	movl $0, n816(%rip)
	movl $1, %r14d
1:	cmpl %r13d, %r14d
	jge 5f
	movq 0(%rsp), %rdi
	incq %rdi
	movl %r14d, %esi
	leaq fA816(%rip), %rdx
	call gen816
	movl %eax, %r15d
	movq 0(%rsp), %rdi
	incq %rdi
	movslq %r14d, %rcx
	addq %rcx, %rdi
	movl %r13d, %esi
	subl %r14d, %esi
	leaq fB816(%rip), %rdx
	call gen816
	movl %eax, 16(%rsp)
	xorl %ebx, %ebx
2:	cmpl %r15d, %ebx
	jge 4f
	movl $0, 20(%rsp)
3:	movl 20(%rsp), %eax
	cmpl 16(%rsp), %eax
	jge 31f
	movl $32, %edi
	call malloc@PLT
	movq %rax, %r12
	movq %rax, %rdi
	leaq fmt816(%rip), %rsi
	movslq %ebx, %rcx
	imulq $24, %rcx, %rcx
	leaq fA816(%rip), %rdx
	addq %rcx, %rdx
	movslq 20(%rsp), %rcx
	imulq $24, %rcx, %rcx
	leaq fB816(%rip), %r10
	addq %rcx, %r10
	movq %r10, %rcx
	call sprintf@PLT
	movl n816(%rip), %ecx
	cmpl $4096, %ecx
	jge 32f
	movslq %ecx, %rcx
	leaq out816(%rip), %rax
	movq %r12, (%rax,%rcx,8)
	incl n816(%rip)
32:	incl 20(%rsp)
	jmp 3b
31:	incl %ebx
	jmp 2b
4:	incl %r14d
	jmp 1b
5:	movl n816(%rip), %eax
	movslq %eax, %rdi
	testq %rdi, %rdi
	jnz 51f
	movl $1, %edi
51:	shlq $3, %rdi
	call malloc@PLT
	movq %rax, %rbx
	xorl %ecx, %ecx
52:	cmpl n816(%rip), %ecx
	jge 54f
	movslq %ecx, %rsi
	leaq out816(%rip), %rdx
	movq (%rdx,%rsi,8), %rdx
	movq %rdx, (%rbx,%rsi,8)
	incl %ecx
	jmp 52b
54:	movq 8(%rsp), %rax
	movl n816(%rip), %edx
	movl %edx, (%rax)
	movq %rbx, %rax
	addq $40, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret

# gen816(rdi=src, esi=len, rdx=dst) -> eax=count
gen816:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $24, %rsp
	movq %rdi, %r12
	movl %esi, %r13d
	movq %rdx, %r14
	xorl %ebx, %ebx
	cmpl $1, %r13d
	je 1f
	cmpb $48, (%r12)
	je 2f
1:	movslq %ebx, %rcx
	imulq $24, %rcx, %rcx
	leaq (%r14,%rcx), %rdi
	movq %r12, %rsi
	movl %r13d, %edx
	movl $0, %r15d
11:	cmpl %edx, %r15d
	jge 12f
	movslq %r15d, %rcx
	movzbl (%rsi,%rcx), %eax
	movb %al, (%rdi,%rcx)
	incl %r15d
	jmp 11b
12:	movslq %edx, %rcx
	movb $0, (%rdi,%rcx)
	incl %ebx
2:	movl $1, %r15d
3:	cmpl %r13d, %r15d
	jge 9f
	movslq %r13d, %rcx
	movzbl -1(%r12,%rcx), %eax
	cmpl $48, %eax
	je 8f
	cmpl $1, %r15d
	je 4f
	cmpb $48, (%r12)
	je 8f
4:	movslq %ebx, %rcx
	imulq $24, %rcx, %rcx
	leaq (%r14,%rcx), %rdi
	movq %r12, %rsi
	xorl %edx, %edx
41:	cmpl %r15d, %edx
	jge 42f
	movslq %edx, %rcx
	movzbl (%rsi,%rcx), %eax
	movb %al, (%rdi,%rcx)
	incl %edx
	jmp 41b
42:	movslq %edx, %rcx
	movb $46, (%rdi,%rcx)
	incq %rcx
	incl %edx
43:	cmpl %r13d, %edx
	jge 44f
	movslq %edx, %rax
	movzbl (%rsi,%rax), %eax
	movb %al, (%rdi,%rcx)
	incq %rcx
	incl %edx
	jmp 43b
44:	movb $0, (%rdi,%rcx)
	incl %ebx
8:	incl %r15d
	jmp 3b
9:	movl %ebx, %eax
	addq $24, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
	.section .rodata
fmt816:	.string "(%s, %s)"
	.bss
	.align 16
fA816:	.space 384
fB816:	.space 384
out816:	.space 32768
	.align 4
n816:	.space 4
	.section .note.GNU-stack,"",@progbits