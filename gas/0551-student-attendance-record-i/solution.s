# LeetCode 551. Student Attendance Record I
# bool checkRecord(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 al
# 最多一个 'A'，且不能出现连续三个 'L'

    .text
    .globl  checkRecord
    .type   checkRecord, @function
checkRecord:
    xorl    %eax, %eax              # 'A' 计数
    xorl    %ecx, %ecx              # 下标
    xorl    %edx, %edx              # 连续 'L' 计数
.Lcr_loop:
    movb    (%rdi,%rcx), %r8b
    testb   %r8b, %r8b
    jz      .Lcr_true
    cmpb    $65, %r8b               # 'A'
    jne     .Lcr_not_absent
    incl    %eax
    cmpl    $1, %eax
    jg      .Lcr_false
    xorl    %edx, %edx
    jmp     .Lcr_next
.Lcr_not_absent:
    cmpb    $76, %r8b               # 'L'
    jne     .Lcr_reset_late
    incl    %edx
    cmpl    $3, %edx
    jge     .Lcr_false
    jmp     .Lcr_next
.Lcr_reset_late:
    xorl    %edx, %edx
.Lcr_next:
    incl    %ecx
    jmp     .Lcr_loop
.Lcr_true:
    movl    $1, %eax
    ret
.Lcr_false:
    xorl    %eax, %eax
    ret
    .size   checkRecord, .-checkRecord

    .section .note.GNU-stack,"",@progbits