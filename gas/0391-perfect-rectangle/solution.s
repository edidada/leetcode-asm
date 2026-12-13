# LeetCode 391. Perfect Rectangle
# bool isRectangleCover(int **rectangles, int n, int *colSize)
# 角点编码 (x<<32)|y 排序后奇偶校验，再比面积与四个外包角。

	.text
	.globl	isRectangleCover
isRectangleCover:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp
	movl	%esi, n391(%rip)
	movq	%rdi, rects391(%rip)
	testl	%esi, %esi
	je	.L391_false
	movq	$0, area391(%rip)
	movl	$0x7fffffff, minx391(%rip)
	movl	$0x7fffffff, miny391(%rip)
	movl	$0, maxx391(%rip)
	movl	$0, maxy391(%rip)
	movl	%esi, %edi
	shll	$5, %edi
	movl	%edi, %edi
	call	malloc@PLT
	movq	%rax, keys391(%rip)
	movq	%rax, %r13
	xorl	%ecx, %ecx
.L391_fill:
	cmpl	n391(%rip), %ecx
	jge	.L391_sort
	movq	rects391(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	movl	(%rax), %r8d
	movl	4(%rax), %r9d
	movl	8(%rax), %r10d
	movl	12(%rax), %r11d
	movl	%r10d, %eax
	subl	%r8d, %eax
	movslq	%eax, %rax
	movl	%r11d, %edx
	subl	%r9d, %edx
	movslq	%edx, %rdx
	imulq	%rdx, %rax
	addq	%rax, area391(%rip)
	cmpl	minx391(%rip), %r8d
	jge	.L391_no_minx
	movl	%r8d, minx391(%rip)
.L391_no_minx:
	cmpl	miny391(%rip), %r9d
	jge	.L391_no_miny
	movl	%r9d, miny391(%rip)
.L391_no_miny:
	cmpl	maxx391(%rip), %r10d
	jle	.L391_no_maxx
	movl	%r10d, maxx391(%rip)
.L391_no_maxx:
	cmpl	maxy391(%rip), %r11d
	jle	.L391_no_maxy
	movl	%r11d, maxy391(%rip)
.L391_no_maxy:
	movl	%ecx, %eax
	shll	$5, %eax
	leaq	(%r13,%rax), %rdi
	movl	%r8d, %eax
	shlq	$32, %rax
	movl	%r9d, %edx
	orq	%rdx, %rax
	movq	%rax, (%rdi)
	movl	%r8d, %eax
	shlq	$32, %rax
	movl	%r11d, %edx
	orq	%rdx, %rax
	movq	%rax, 8(%rdi)
	movl	%r10d, %eax
	shlq	$32, %rax
	movl	%r9d, %edx
	orq	%rdx, %rax
	movq	%rax, 16(%rdi)
	movl	%r10d, %eax
	shlq	$32, %rax
	movl	%r11d, %edx
	orq	%rdx, %rax
	movq	%rax, 24(%rdi)
	incl	%ecx
	jmp	.L391_fill
.L391_sort:
	movq	keys391(%rip), %rdi
	movl	n391(%rip), %esi
	shll	$2, %esi
	movl	$8, %edx
	leaq	cmp391(%rip), %rcx
	call	qsort@PLT
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	n391(%rip), %r10d
	shll	$2, %r10d
	movq	keys391(%rip), %r13
.L391_scan:
	cmpl	%r10d, %r8d
	jge	.L391_check
	movq	(%r13,%r8,8), %rax
	movl	%r8d, %ecx
	xorl	%r11d, %r11d
.L391_run:
	cmpl	%r10d, %ecx
	jge	.L391_run_done
	cmpq	%rax, (%r13,%rcx,8)
	jne	.L391_run_done
	incl	%r11d
	incl	%ecx
	jmp	.L391_run
.L391_run_done:
	testl	$1, %r11d
	jz	.L391_scan_next
	cmpl	$8, %r9d
	jge	.L391_odd_overflow
	leaq	odd391(%rip), %rdx
	movq	%rax, (%rdx,%r9,8)
	incl	%r9d
	jmp	.L391_scan_next
.L391_odd_overflow:
	movl	$1, fail391(%rip)
.L391_scan_next:
	movl	%ecx, %r8d
	jmp	.L391_scan
.L391_check:
	movl	%r9d, oddn391(%rip)
	cmpl	$0, fail391(%rip)
	jne	.L391_false
	movl	maxx391(%rip), %eax
	subl	minx391(%rip), %eax
	movslq	%eax, %rax
	movl	maxy391(%rip), %edx
	subl	miny391(%rip), %edx
	movslq	%edx, %rdx
	imulq	%rdx, %rax
	cmpq	area391(%rip), %rax
	jne	.L391_false
	cmpl	$4, %r9d
	jne	.L391_false
	leaq	cx391(%rip), %rax
	movl	minx391(%rip), %ecx
	movl	%ecx, (%rax)
	movl	maxx391(%rip), %ecx
	movl	%ecx, 4(%rax)
	movl	%ecx, 8(%rax)
	movl	minx391(%rip), %ecx
	movl	%ecx, 12(%rax)
	leaq	cy391(%rip), %rax
	movl	miny391(%rip), %ecx
	movl	%ecx, (%rax)
	movl	%ecx, 4(%rax)
	movl	maxy391(%rip), %ecx
	movl	%ecx, 8(%rax)
	movl	%ecx, 12(%rax)
	xorl	%r8d, %r8d
.L391_corner:
	cmpl	$4, %r8d
	jge	.L391_true
	leaq	cx391(%rip), %rax
	movl	(%rax,%r8,4), %esi
	leaq	cy391(%rip), %rax
	movl	(%rax,%r8,4), %edx
	movl	%esi, %eax
	shlq	$32, %rax
	orq	%rdx, %rax
	movq	%rax, %r11
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
.L391_corner_scan:
	cmpl	oddn391(%rip), %ecx
	jge	.L391_corner_done
	leaq	odd391(%rip), %rdx
	cmpq	%r11, (%rdx,%rcx,8)
	jne	.L391_corner_next
	incl	%r9d
.L391_corner_next:
	incl	%ecx
	jmp	.L391_corner_scan
.L391_corner_done:
	cmpl	$1, %r9d
	jne	.L391_false
	incl	%r8d
	jmp	.L391_corner
.L391_true:
	movl	$1, %eax
	jmp	.L391_out
.L391_false:
	xorl	%eax, %eax
.L391_out:
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret

cmp391:
	movq	(%rdi), %rax
	movq	(%rsi), %rdx
	cmpq	%rdx, %rax
	jb	.L391_less
	ja	.L391_greater
	xorl	%eax, %eax
	ret
.L391_less:
	movl	$-1, %eax
	ret
.L391_greater:
	movl	$1, %eax
	ret

	.bss
	.align 8
rects391:	.zero 8
keys391:	.zero 8
area391:	.zero 8
odd391:		.zero 64
	.align 4
oddn391:	.zero 4
fail391:	.zero 4
n391:		.zero 4
minx391:	.zero 4
miny391:	.zero 4
maxx391:	.zero 4
maxy391:	.zero 4
cx391:		.zero 16
cy391:		.zero 16

	.section .note.GNU-stack,"",@progbits
