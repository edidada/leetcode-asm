# LeetCode 1185. Day of the Week
# char *dayOfTheWeek(int day, int month, int year)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = day, esi = month, edx = year
# 用 Zeller 同余公式求星期几，再按 10 字节定长名称表复制到静态缓冲区

    .text
    .globl  dayOfTheWeek
    .type   dayOfTheWeek, @function
dayOfTheWeek:
    cmpl    $3, %esi
    jge     .Ldw_month_ok
    addl    $12, %esi               # 1、2 月看作上一年 13、14 月
    decl    %edx
.Ldw_month_ok:
    movl    %edx, %eax
    xorl    %edx, %edx
    movl    $100, %r8d
    divl    %r8d
    movl    %eax, %r9d              # J = year / 100
    movl    %edx, %r10d             # K = year % 100
    movl    %esi, %eax
    incl    %eax
    imull   $13, %eax, %eax
    xorl    %edx, %edx
    movl    $5, %r8d
    divl    %r8d                    # 13*(m+1)/5
    addl    %edi, %eax              # + day
    addl    %r10d, %eax             # + K
    movl    %r10d, %r11d
    shrl    $2, %r11d
    addl    %r11d, %eax             # + K/4
    movl    %r9d, %r11d
    shrl    $2, %r11d
    addl    %r11d, %eax             # + J/4
    imull   $5, %r9d, %r9d
    addl    %r9d, %eax              # + 5*J
    xorl    %edx, %edx
    movl    $7, %r8d
    divl    %r8d
    movl    %edx, %eax              # h：0=Saturday, 1=Sunday, ...
    leaq    day_names(%rip), %r8
    imull   $10, %eax, %eax
    addq    %rax, %r8
    leaq    day_name_buffer(%rip), %r9
    xorl    %ecx, %ecx
.Ldw_copy:
    cmpl    $10, %ecx
    jge     .Ldw_done
    movb    (%r8,%rcx), %dl
    movb    %dl, (%r9,%rcx)
    incl    %ecx
    jmp     .Ldw_copy
.Ldw_done:
    movq    %r9, %rax
    ret
    .size   dayOfTheWeek, .-dayOfTheWeek

    .section .rodata
    .align  1
day_names:
    .ascii  "Saturday"
    .byte   0, 0
    .ascii  "Sunday"
    .byte   0, 0, 0, 0
    .ascii  "Monday"
    .byte   0, 0, 0, 0
    .ascii  "Tuesday"
    .byte   0, 0, 0
    .ascii  "Wednesday"
    .byte   0
    .ascii  "Thursday"
    .byte   0, 0
    .ascii  "Friday"
    .byte   0, 0, 0, 0

    .bss
day_name_buffer:
    .zero   10

    .section .note.GNU-stack,"",@progbits