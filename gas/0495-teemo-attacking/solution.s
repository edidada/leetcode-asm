# LeetCode 495. Teemo Attacking
# int findPoisonedDuration(int *timeSeries, int timeSeriesSize, int duration)

	.text
	.globl	findPoisonedDuration
	.type	findPoisonedDuration, @function
findPoisonedDuration:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
.L495loop:
	cmpl	%esi, %ecx
	jge	.L495done
	movslq	%ecx, %r8
	movl	(%rdi,%r8,4), %r9d
	addl	%edx, %eax
	leal	1(%rcx), %r10d
	cmpl	%esi, %r10d
	jge	.L495next
	movslq	%r10d, %r10
	movl	(%rdi,%r10,4), %r11d
	subl	%r9d, %r11d
	cmpl	%edx, %r11d
	jge	.L495next
	subl	%edx, %eax
	addl	%r11d, %eax
.L495next:
	incl	%ecx
	jmp	.L495loop
.L495done:
	ret
	.size	findPoisonedDuration, .-findPoisonedDuration