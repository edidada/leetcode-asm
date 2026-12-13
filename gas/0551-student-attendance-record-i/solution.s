# LeetCode 551. Student Attendance Record I
# bool checkRecord(char *s)

	.text
	.globl	checkRecord
	.type	checkRecord, @function
checkRecord:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	xorl	%edx, %edx
.L551loop:
	movsbl	(%rdi,%rdx), %r8d
	testl	%r8d, %r8d
	jz	.L551ok
	cmpb	$65, %r8b
	jne	.L551chkL
	incl	%eax
	cmpl	$1, %eax
	jg	.L551no
	xorl	%ecx, %ecx
	jmp	.L551next
.L551chkL:
	cmpb	$76, %r8b
	jne	.L551reset
	incl	%ecx
	cmpl	$3, %ecx
	jge	.L551no
	jmp	.L551next
.L551reset:
	xorl	%ecx, %ecx
.L551next:
	incl	%edx
	jmp	.L551loop
.L551ok:
	movl	$1, %eax
	ret
.L551no:
	xorl	%eax, %eax
	ret
	.size	checkRecord, .-checkRecord