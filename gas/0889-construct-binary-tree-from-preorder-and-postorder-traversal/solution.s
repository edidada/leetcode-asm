# LeetCode 889. Construct Binary Tree from Preorder and Postorder Traversal
	.text
	.globl constructFromPrePost
constructFromPrePost:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $16, %rsp
	call build889
	addq $16, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret

# build889(rdi=pre, rsi=post, edx=len) -> rax
build889:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	testl %edx, %edx
	jz 9f
	movq %rdi, %r12
	movq %rsi, %r13
	movl %edx, %r14d
	movl $24, %edi
	call malloc@PLT
	movq %rax, %r15
	movl (%r12), %edx
	movl %edx, (%r15)
	movq $0, 8(%r15)
	movq $0, 16(%r15)
	cmpl $1, %r14d
	jle 8f
	movl 4(%r12), %ebx
	xorl %ecx, %ecx
1:	movl %r14d, %eax
	decl %eax
	cmpl %eax, %ecx
	jge 8f
	cmpl (%r13,%rcx,4), %ebx
	je 2f
	incl %ecx
	jmp 1b
2:	# 左段长度 = ecx+1
	movl %ecx, %edx
	incl %edx
	movl %edx, (%rsp)
	movq %r12, %rdi
	addq $4, %rdi
	movq %r13, %rsi
	call build889
	movq %rax, 8(%r15)
	movl (%rsp), %eax
	movl %r14d, %edx
	subl %eax, %edx
	decl %edx
	movslq %eax, %rcx
	leaq (%r12,%rcx,4), %rdi
	leaq (%r13,%rcx,4), %rsi
	call build889
	movq %rax, 16(%r15)
8:	movq %r15, %rax
	jmp 10f
9:	xorl %eax, %eax
10:	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
	.section .note.GNU-stack,"",@progbits