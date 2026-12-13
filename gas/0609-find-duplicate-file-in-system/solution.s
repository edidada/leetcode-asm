# LeetCode 609. Find Duplicate File in System
	.text
	.globl findDuplicate
findDuplicate:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $56, %rsp
	movq %rdi, 0(%rsp)
	movl %esi, 8(%rsp)
	movq %rdx, 16(%rsp)
	movl $0, ng609(%rip)
	xorl %r12d, %r12d
1:	cmpl 8(%rsp), %r12d
	jge 8f
	movq 0(%rsp), %rax
	movslq %r12d, %rcx
	movq (%rax,%rcx,8), %r13
	# 目录名 -> dir609（到空格/0）
	leaq dir609(%rip), %rdi
	xorl %ebx, %ebx
2:	movzbl (%r13), %eax
	testl %eax, %eax
	jz 3f
	cmpl $32, %eax
	je 3f
	movb %al, (%rdi,%rbx)
	incl %ebx
	incq %r13
	jmp 2b
3:	movb $0, (%rdi,%rbx)
	incq %r13
	# 逐个内容 token
4:	movzbl (%r13), %eax
	testl %eax, %eax
	jz 7f
	# token -> tok609
	leaq tok609(%rip), %rdi
	xorl %r14d, %r14d
5:	movzbl (%r13), %eax
	testl %eax, %eax
	jz 51f
	cmpl $32, %eax
	je 51f
	movb %al, (%rdi,%r14)
	incl %r14d
	incq %r13
	jmp 5b
51:	movb $0, (%rdi,%r14)
	cmpl $0, (%r13)
	je 52f
	incq %r13
52:	# entry = dir/tok -> ent609
	leaq ent609(%rip), %rdi
	leaq dir609(%rip), %rsi
	xorl %ebx, %ebx
53:	movzbl (%rsi), %eax
	testl %eax, %eax
	jz 54f
	movb %al, (%rdi,%rbx)
	incl %ebx
	incq %rsi
	jmp 53b
54:	movb $47, (%rdi,%rbx)
	incl %ebx
	leaq tok609(%rip), %rsi
55:	movzbl (%rsi), %eax
	testl %eax, %eax
	jz 56f
	movb %al, (%rdi,%rbx)
	incl %ebx
	incq %rsi
	jmp 55b
56:	movb $0, (%rdi,%rbx)
	# 查找分组
	xorl %r15d, %r15d
57:	cmpl ng609(%rip), %r15d
	jge 59f
	leaq key609(%rip), %rax
	movslq %r15d, %rcx
	imulq $128, %rcx, %rcx
	addq %rcx, %rax
	leaq tok609(%rip), %rsi
	movq %rax, %rdi
	call strcmp@PLT
	testl %eax, %eax
	jz 58f
	incl %r15d
	jmp 57b
58:	# 追加 " entry"
	movl ng609(%rip), %eax
	movslq %r15d, %rcx
	imulq $4096, %rcx, %rcx
	leaq val609(%rip), %rdi
	addq %rcx, %rdi
	call strlen@PLT
	movq %rax, %rbx
	movq %rbx, %rax
	cmpl $0, cnt609(%rip)
	# 长度>0 时先加空格
	testq %rbx, %rbx
	jz 581f
	leaq val609(%rip), %rdi
	movslq %r15d, %rcx
	imulq $4096, %rcx, %rcx
	addq %rcx, %rdi
	movb $32, (%rdi,%rbx)
	incq %rbx
581:	leaq val609(%rip), %rdi
	movslq %r15d, %rcx
	imulq $4096, %rcx, %rcx
	addq %rcx, %rdi
	addq %rbx, %rdi
	leaq ent609(%rip), %rsi
	call strcpy@PLT
	movslq %r15d, %rcx
	leaq cnt609(%rip), %rdx
	incl (%rdx,%rcx,4)
	jmp 4b
59:	# 新建分组
	cmpl $200, ng609(%rip)
	jge 4b
	movslq ng609(%rip), %rcx
	imulq $128, %rcx, %rcx
	leaq key609(%rip), %rdi
	addq %rcx, %rdi
	leaq tok609(%rip), %rsi
	call strcpy@PLT
	movslq ng609(%rip), %rcx
	imulq $4096, %rcx, %rcx
	leaq val609(%rip), %rdi
	addq %rcx, %rdi
	leaq ent609(%rip), %rsi
	call strcpy@PLT
	movslq ng609(%rip), %rcx
	leaq cnt609(%rip), %rdx
	movl $1, (%rdx,%rcx,4)
	incl ng609(%rip)
	jmp 4b
7:	incl %r12d
	jmp 1b
8:	# 输出
	movl $0, nout609(%rip)
	movl ng609(%rip), %eax
	movslq %eax, %rdi
	testq %rdi, %rdi
	jnz 81f
	movl $1, %edi
81:	shlq $3, %rdi
	call malloc@PLT
	movq %rax, out609(%rip)
	xorl %r15d, %r15d
82:	cmpl ng609(%rip), %r15d
	jge 85f
	movslq %r15d, %rcx
	leaq cnt609(%rip), %rdx
	cmpl $1, (%rdx,%rcx,4)
	jle 84f
	movslq %r15d, %rcx
	imulq $4096, %rcx, %rcx
	leaq val609(%rip), %rdi
	addq %rcx, %rdi
	call strlen@PLT
	incq %rax
	movq %rax, %rdi
	call malloc@PLT
	movq %rax, %rbx
	movq %rax, %rdi
	movslq %r15d, %rcx
	imulq $4096, %rcx, %rcx
	leaq val609(%rip), %rsi
	addq %rcx, %rsi
	call strcpy@PLT
	movq out609(%rip), %rax
	movl nout609(%rip), %ecx
	movslq %ecx, %rcx
	movq %rbx, (%rax,%rcx,8)
	incl nout609(%rip)
84:	incl %r15d
	jmp 82b
85:	movq 16(%rsp), %rax
	movl nout609(%rip), %edx
	movl %edx, (%rax)
	movq out609(%rip), %rax
	addq $56, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
	.bss
	.align 16
dir609:	.space 512
tok609:	.space 512
ent609:	.space 1024
key609:	.space 25600
val609:	.space 819200
cnt609:	.space 800
	.align 8
out609:	.space 8
	.align 4
ng609:	.space 4
nout609:	.space 4
	.section .note.GNU-stack,"",@progbits