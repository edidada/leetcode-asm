# LeetCode 971. Flip Binary Tree To Match Preorder Traversal
	.text
	.globl flipMatchVoyage
flipMatchVoyage:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $16, %rsp
	movq %rdi, %r12
	movq %rsi, %r13
	movl %edx, %r14d
	movq %rcx, %r15
	movq %r13, voy971(%rip)
	movl %r14d, n971(%rip)
	movl $0, idx971(%rip)
	movl $1, ok971(%rip)
	movl $0, cnt971(%rip)
	movq %r12, %rdi
	call dfs971
	movl idx971(%rip), %eax
	cmpl %r14d, %eax
	je 1f
	movl $0, ok971(%rip)
1:	cmpl $0, ok971(%rip)
	jne 2f
	movl $0, (%r15)
	leaq empty971(%rip), %rax
	jmp 3f
2:	movl cnt971(%rip), %eax
	movl %eax, (%r15)
	leaq out971(%rip), %rax
3:	addq $16, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret

dfs971:
	testq %rdi, %rdi
	jz 9f
	pushq %rbx
	pushq %r12
	pushq %r13
	movq %rdi, %r12
	movl idx971(%rip), %eax
	cmpl n971(%rip), %eax
	jl 0f
	movl $0, ok971(%rip)
	jmp 9f
0:	movl (%r12), %edx
	movq voy971(%rip), %rcx
	cmpl (%rcx,%rax,4), %edx
	je 5f
	movl $0, ok971(%rip)
	jmp 9f
5:	incl idx971(%rip)
	movq 8(%r12), %rbx
	movq 16(%r12), %r13
	testq %rbx, %rbx
	jnz 1f
	movq %r13, %rdi
	call dfs971
	jmp 9f
1:	movl idx971(%rip), %eax
	cmpl n971(%rip), %eax
	jge 2f
	movl (%rbx), %edx
	movq voy971(%rip), %rcx
	cmpl (%rcx,%rax,4), %edx
	je 2f
	testq %r13, %r13
	jz 2f
	movl (%r13), %edx
	cmpl (%rcx,%rax,4), %edx
	jne 2f
	movl cnt971(%rip), %eax
	leaq out971(%rip), %rcx
	movl (%r12), %edx
	movl %edx, (%rcx,%rax,4)
	incl cnt971(%rip)
	movq %r13, %rdi
	call dfs971
	movq %rbx, %rdi
	call dfs971
	jmp 9f
2:	movq %rbx, %rdi
	call dfs971
	movq %r13, %rdi
	call dfs971
9:	popq %r13
	popq %r12
	popq %rbx
	ret
	.bss
	.align 8
voy971:	.space 8
	.align 4
n971:	.space 4
idx971:	.space 4
ok971:	.space 4
cnt971:	.space 4
out971:	.space 512
empty971:	.space 4
	.section .note.GNU-stack,"",@progbits