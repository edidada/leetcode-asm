	.text
	.globl	minRefuelStops
	.type	minRefuelStops, @function
minRefuelStops:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movl	%edi, %r12d
	movslq	%esi, %r15
	movq	%rdx, %r13
	movl	%ecx, %r14d
	leaq	sp871(%rip), %rdi
	leaq	sf871(%rip), %rsi
	xorl	%ecx, %ecx
.L871cp:
	cmpl	%r14d, %ecx
	jge	.L871cpe
	movslq	%ecx, %rax
	movq	(%r13,%rax,8), %rdx
	movl	(%rdx), %r8d
	movl	4(%rdx), %r9d
	movl	%r8d, (%rdi,%rax,4)
	movl	%r9d, (%rsi,%rax,4)
	incl	%ecx
	jmp	.L871cp
.L871cpe:
	movl	$1, %ecx
.L871si:
	cmpl	%r14d, %ecx
	jge	.L871sie
	movslq	%ecx, %rax
	movl	(%rdi,%rax,4), %edx
	movl	(%rsi,%rax,4), %r8d
	movl	%ecx, %r9d
.L871sj:
	testl	%r9d, %r9d
	je	.L871sjd
	movslq	%r9d, %r10
	decq	%r10
	movl	(%rdi,%r10,4), %eax
	cmpl	%edx, %eax
	jle	.L871sjd
	movl	%eax, 4(%rdi,%r10,4)
	movl	(%rsi,%r10,4), %eax
	movl	%eax, 4(%rsi,%r10,4)
	decl	%r9d
	jmp	.L871sj
.L871sjd:
	movslq	%r9d, %r10
	movl	%edx, (%rdi,%r10,4)
	movl	%r8d, (%rsi,%r10,4)
	incl	%ecx
	jmp	.L871si
.L871sie:
	leaq	hp871(%rip), %r9
	xorl	%r8d, %r8d
	xorl	%ebx, %ebx
	xorl	%ebp, %ebp
.L871gl:
	cmpq	%r12, %r15
	jge	.L871done
.L871pl:
	cmpl	%r14d, %ebx
	jge	.L871pld
	movslq	%ebx, %rax
	movslq	(%rdi,%rax,4), %rcx
	cmpq	%r15, %rcx
	jg	.L871pld
	movslq	(%rsi,%rax,4), %rcx
	movl	%r8d, %edx
.L871pu:
	testl	%edx, %edx
	je	.L871pup
	movl	%edx, %r10d
	decl	%r10d
	shrl	$1, %r10d
	movslq	%r10d, %r11
	movl	(%r9,%r11,4), %eax
	cmpl	%ecx, %eax
	jge	.L871pup
	movslq	%edx, %r11
	movl	%eax, (%r9,%r11,4)
	movl	%r10d, %edx
	jmp	.L871pu
.L871pup:
	movslq	%edx, %r11
	movl	%ecx, (%r9,%r11,4)
	incl	%r8d
	incl	%ebx
	jmp	.L871pl
.L871pld:
	testl	%r8d, %r8d
	je	.L871fail
	movl	(%r9), %eax
	movslq	%eax, %rcx
	addq	%rcx, %r15
	incl	%ebp
	decl	%r8d
	testl	%r8d, %r8d
	je	.L871gl
	movslq	%r8d, %r11
	movl	(%r9,%r11,4), %edx
	xorl	%r10d, %r10d
.L871pd:
	movl	%r10d, %eax
	leal	1(%rax,%rax), %eax
	cmpl	%r8d, %eax
	jge	.L871pdd
	movslq	%eax, %r11
	movl	(%r9,%r11,4), %ecx
	cmpl	4(%r9,%r11,4), %ecx
	jge	.L871pc
	incl	%eax
	movslq	%eax, %r11
	movl	(%r9,%r11,4), %ecx
.L871pc:
	cmpl	%ecx, %edx
	jge	.L871pdd
	movslq	%r10d, %r13
	movl	%ecx, (%r9,%r13,4)
	movl	%eax, %r10d
	jmp	.L871pd
.L871pdd:
	movslq	%r10d, %r13
	movl	%edx, (%r9,%r13,4)
	jmp	.L871gl
.L871fail:
	movl	$-1, %ebp
.L871done:
	movl	%ebp, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	minRefuelStops, .-minRefuelStops
	.bss
	.align	32
sp871:
	.zero	2048
sf871:
	.zero	2048
hp871:
	.zero	2048
	.section	.note.GNU-stack,"",@progbits