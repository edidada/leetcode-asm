# LeetCode 968. Binary Tree Cameras
	.text
	.globl minCameraCover
minCameraCover:
	subq $8, %rsp
	movl $0, cam968(%rip)
	call dfs968
	testl %eax, %eax
	jnz 1f
	incl cam968(%rip)
1:	movl cam968(%rip), %eax
	addq $8, %rsp
	ret

# dfs968(rdi=node) -> eax: 0 未覆盖, 1 有摄像头, 2 已覆盖
dfs968:
	testq %rdi, %rdi
	jnz 1f
	movl $2, %eax
	ret
1:	pushq %rbx
	pushq %r12
	pushq %r13
	movq %rdi, %r12
	movq 8(%r12), %rdi
	call dfs968
	movl %eax, %ebx
	movq 16(%r12), %rdi
	call dfs968
	movl %eax, %r13d
	testl %ebx, %ebx
	jz 2f
	testl %r13d, %r13d
	jz 2f
	cmpl $1, %ebx
	je 3f
	cmpl $1, %r13d
	je 3f
	xorl %eax, %eax
	jmp 4f
2:	incl cam968(%rip)
	movl $1, %eax
	jmp 4f
3:	movl $2, %eax
4:	popq %r13
	popq %r12
	popq %rbx
	ret
	.bss
	.align 4
cam968:	.space 4
	.section .note.GNU-stack,"",@progbits