# LeetCode 2409. Count Days Spent Together
# int countDaysTogether(char *arriveAlice, char *leaveAlice,
#                       char *arriveBob, char *leaveBob)
# 把 "MM-DD" 转成一年中的第几天，然后求两个区间的交集长度。
# 2023 年不是闰年，2 月按 28 天计算。
#
# System V AMD64 ABI: rdi, rsi, rdx, rcx = 四个日期字符串，返回值 eax

    .text
# 把 "MM-DD" 转成一年中的第几天；rdi = 字符串，返回 eax
.Ldoy:
    movzbl  (%rdi), %eax
    subl    $48, %eax               # '0'
    imull   $10, %eax
    movzbl  1(%rdi), %ecx
    subl    $48, %ecx
    addl    %ecx, %eax              # 月份
    movzbl  3(%rdi), %edx
    subl    $48, %edx
    imull   $10, %edx
    movzbl  4(%rdi), %ecx
    subl    $48, %ecx
    addl    %ecx, %edx              # 日
    leaq    month_cum(%rip), %rsi
    decl    %eax
    movzwl  (%rsi,%rax,2), %eax     # 本月之前的天数
    addl    %edx, %eax
    ret

    .globl  countDaysTogether
    .type   countDaysTogether, @function
countDaysTogether:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # arriveAlice
    movq    %rsi, %r13              # leaveAlice
    movq    %rdx, %r14              # arriveBob
    movq    %rcx, %r15              # leaveBob

    movq    %r12, %rdi
    call    .Ldoy
    movl    %eax, %r8d              # alice 到达
    movq    %r14, %rdi
    call    .Ldoy
    cmpl    %r8d, %eax
    jge     .Lcdt_start_b
    movl    %r8d, %r9d              # start = max
    jmp     .Lcdt_end_side
.Lcdt_start_b:
    movl    %eax, %r9d

.Lcdt_end_side:
    movq    %r13, %rdi
    call    .Ldoy
    movl    %eax, %r10d             # alice 离开
    movq    %r15, %rdi
    call    .Ldoy
    cmpl    %r10d, %eax
    jle     .Lcdt_end_b
    movl    %r10d, %r11d            # end = min
    jmp     .Lcdt_finish
.Lcdt_end_b:
    movl    %eax, %r11d

.Lcdt_finish:
    movl    %r11d, %eax
    subl    %r9d, %eax
    incl    %eax                    # 区间长度
    cmpl    $0, %eax
    jg      .Lcdt_ret
    xorl    %eax, %eax
.Lcdt_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   countDaysTogether, .-countDaysTogether

    .section .rodata
    .align  2
month_cum:
    .word   0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334

    .section .note.GNU-stack,"",@progbits