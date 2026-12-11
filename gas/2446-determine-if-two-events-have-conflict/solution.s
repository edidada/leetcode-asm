# LeetCode 2446. Determine if Two Events Have Conflict
# bool haveConflict(char **event1, int *event1Size, char **event2, int *event2Size)
# 把 "HH:MM" 转成分钟数，再用区间重叠条件判断。
#
# System V AMD64 ABI: rdi = event1, rsi = event1Size, rdx = event2,
#                     rcx = event2Size, 返回值 al

    .text
# rdi = "HH:MM" -> eax = 分钟数
.Lev_parse:
    movzbl  (%rdi), %eax
    subl    $48, %eax               # '0'
    imull   $10, %eax
    movzbl  1(%rdi), %ecx
    subl    $48, %ecx
    addl    %ecx, %eax
    imull   $60, %eax

    movzbl  3(%rdi), %ecx
    subl    $48, %ecx
    imull   $10, %ecx
    movzbl  4(%rdi), %edx
    subl    $48, %edx
    addl    %edx, %ecx
    addl    %ecx, %eax
    ret

    .globl  haveConflict
    .type   haveConflict, @function
haveConflict:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx              # event1
    movq    %rdx, %rbp              # event2

    movq    (%rbx), %rdi
    call    .Lev_parse
    movl    %eax, %r12d             # start1
    movq    8(%rbx), %rdi
    call    .Lev_parse
    movl    %eax, %r13d             # end1
    movq    (%rbp), %rdi
    call    .Lev_parse
    movl    %eax, %r14d             # start2
    movq    8(%rbp), %rdi
    call    .Lev_parse
    movl    %eax, %r15d             # end2

    xorl    %eax, %eax
    cmpl    %r15d, %r12d
    jg      .Lhc_ret
    cmpl    %r13d, %r14d
    jg      .Lhc_ret
    movl    $1, %eax
.Lhc_ret:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   haveConflict, .-haveConflict

    .section .note.GNU-stack,"",@progbits