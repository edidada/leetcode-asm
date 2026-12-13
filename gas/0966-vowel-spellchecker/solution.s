# LeetCode 966. Vowel Spellchecker
	.text
	.globl spellchecker
spellchecker:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $24, %rsp
	movq %rdi, wl966(%rip)
	movl %esi, wln966(%rip)
	movq %rdx, qs966(%rip)
	movl %ecx, qn966(%rip)
	movq %r8, rsz966(%rip)
	movl %ecx, %eax
	movl %eax, 8(%rsp)
	movslq %ecx, %rdi
	shlq $3, %rdi
	call malloc@PLT
	movq %rax, out966(%rip)
	xorl %r12d, %r12d
1:	cmpl 8(%rsp), %r12d
	jge 6f
	movq $0, (%rsp)
	xorl %r13d, %r13d
2:	cmpl $3, %r13d
	jge 5f
	xorl %r14d, %r14d
3:	cmpl wln966(%rip), %r14d
	jge 4f
	movq wl966(%rip), %rax
	movslq %r14d, %rcx
	movq (%rax,%rcx,8), %rdi
	movq qs966(%rip), %rax
	movslq %r12d, %rcx
	movq (%rax,%rcx,8), %rsi
	movl %r13d, %edx
	call cmp966
	testl %eax, %eax
	jz 31f
	movq wl966(%rip), %rax
	movslq %r14d, %rcx
	movq (%rax,%rcx,8), %rax
	movq %rax, (%rsp)
	jmp 4f
31:	incl %r14d
	jmp 3b
4:	cmpq $0, (%rsp)
	jne 5f
	incl %r13d
	jmp 2b
5:	movq (%rsp), %rax
	testq %rax, %rax
	jnz 51f
	leaq empty966(%rip), %rax
51:	movq out966(%rip), %rdx
	movslq %r12d, %rcx
	movq %rax, (%rdx,%rcx,8)
	incl %r12d
	jmp 1b
6:	movq rsz966(%rip), %rax
	movl 8(%rsp), %edx
	movl %edx, (%rax)
	movq out966(%rip), %rax
	addq $24, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret

# cmp966(rdi=w, rsi=q, edx=mode) -> eax 1/0
cmp966:
1:	movzbl (%rdi), %eax
	movzbl (%rsi), %ecx
	testl %edx, %edx
	jz 3f
	cmpl $65, %eax
	jl 11f
	cmpl $90, %eax
	jg 11f
	addl $32, %eax
11:	cmpl $65, %ecx
	jl 12f
	cmpl $90, %ecx
	jg 12f
	addl $32, %ecx
12:	cmpl $2, %edx
	jne 3f
	# both vowels -> equal
	cmpl $97, %eax
	je 13f
	cmpl $101, %eax
	je 13f
	cmpl $105, %eax
	je 13f
	cmpl $111, %eax
	je 13f
	cmpl $117, %eax
	jne 3f
13:	cmpl $97, %ecx
	je 2f
	cmpl $101, %ecx
	je 2f
	cmpl $105, %ecx
	je 2f
	cmpl $111, %ecx
	je 2f
	cmpl $117, %ecx
	je 2f
3:	cmpl %ecx, %eax
	jne 5f
	testl %eax, %eax
	jz 4f
	incq %rdi
	incq %rsi
	jmp 1b
2:	testl %eax, %eax
	jz 4f
	incq %rdi
	incq %rsi
	jmp 1b
4:	movl $1, %eax
	ret
5:	xorl %eax, %eax
	ret
	.bss
	.align 8
wl966:	.space 8
qs966:	.space 8
rsz966:	.space 8
out966:	.space 8
	.align 4
wln966:	.space 4
qn966:	.space 4
empty966:	.space 4
	.section .note.GNU-stack,"",@progbits