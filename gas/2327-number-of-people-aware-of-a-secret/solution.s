# LeetCode 2327. Number of People Aware of a Secret
# int peopleAwareOfSecret(int n, int delay, int forget)
# dp[d] 表示第 d 天第一次知道秘密的人数。第 i 天新增人数等于所有仍在
# 分享期内的人员之和：j 满足 i-forget+1 <= j <= i-delay。
#
# System V AMD64 ABI: edi = n, esi = delay, edx = forget

    .text
    .globl  peopleAwareOfSecret
    .type   peopleAwareOfSecret, @function
peopleAwareOfSecret:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movl    %edi, %r12d             # n
    movl    %esi, %r13d             # delay
    movl    %edx, %r14d             # forget
    leaq    pas_dp(%rip), %r15

    movl    $1, (%r15)
    movl    $1, %ebx                # day
.Lpas_day_loop:
    cmpl    %r12d, %ebx
    jge     .Lpas_sum

    # lo = max(0, day - forget + 1)
    movl    %ebx, %ecx
    subl    %r14d, %ecx
    incl    %ecx
    testl   %ecx, %ecx
    jns     .Lpas_lo_ok
    xorl    %ecx, %ecx
.Lpas_lo_ok:
    # hi = day - delay
    movl    %ebx, %edx
    subl    %r13d, %edx
    xorl    %eax, %eax
    cmpl    %ecx, %edx
    jl      .Lpas_store

.Lpas_add_loop:
    movl    (%r15,%rcx,4), %esi
    addl    %esi, %eax
    cmpl    $1000000007, %eax
    jb      .Lpas_no_mod
    subl    $1000000007, %eax
.Lpas_no_mod:
    incl    %ecx
    cmpl    %edx, %ecx
    jle     .Lpas_add_loop

.Lpas_store:
    movl    %eax, (%r15,%rbx,4)
    incl    %ebx
    jmp     .Lpas_day_loop

.Lpas_sum:
    # 第 n 天仍记得秘密的人：学习日为 max(0, n-forget) .. n-1
    movl    %r12d, %ecx
    subl    %r14d, %ecx
    testl   %ecx, %ecx
    jns     .Lpas_sum_lo_ok
    xorl    %ecx, %ecx
.Lpas_sum_lo_ok:
    xorl    %eax, %eax
.Lpas_sum_loop:
    cmpl    %r12d, %ecx
    jge     .Lpas_done
    movl    (%r15,%rcx,4), %edx
    addl    %edx, %eax
    cmpl    $1000000007, %eax
    jb      .Lpas_sum_no_mod
    subl    $1000000007, %eax
.Lpas_sum_no_mod:
    incl    %ecx
    jmp     .Lpas_sum_loop

.Lpas_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   peopleAwareOfSecret, .-peopleAwareOfSecret

    .bss
    .align  4
pas_dp:
    .zero   4020

    .section .note.GNU-stack,"",@progbits