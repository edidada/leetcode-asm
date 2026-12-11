# LeetCode 2843. Count Symmetric Integers
# int countSymmetricIntegers(int low, int high)
# 逐个数拆分数字，若位数为偶数且前后两半数字和相等则计数。
#
# System V AMD64 ABI: edi = low, esi = high, 返回值 eax

    .text
    .globl  countSymmetricIntegers
    .type   countSymmetricIntegers, @function
countSymmetricIntegers:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $64, %rsp               # 数字拆分的栈上数组

    movl    %edi, %r12d             # 当前数
    movl    %esi, %r13d             # high
    xorl    %r11d, %r11d            # 答案

.Lcsi_loop:
    cmpl    %r13d, %r12d
    jg      .Lcsi_done

    movl    %r12d, %r14d
    xorl    %r15d, %r15d            # 位数
.Lcsi_extract:
    testl   %r14d, %r14d
    jz      .Lcsi_extracted
    movl    %r14d, %eax
    xorl    %edx, %edx
    movl    $10, %ecx
    divl    %ecx
    movl    %edx, (%rsp,%r15,4)     # 低位在前
    movl    %eax, %r14d
    incl    %r15d
    jmp     .Lcsi_extract

.Lcsi_extracted:
    testl   $1, %r15d
    jnz     .Lcsi_next              # 奇数位不可能对称

    movl    %r15d, %r8d
    shrl    $1, %r8d                # 半长
    xorl    %r9d, %r9d              # 高半部分和
    movl    %r15d, %ecx
    decl    %ecx
    movl    %r8d, %edx
.Lcsi_sum_high:
    testl   %edx, %edx
    jz      .Lcsi_sum_low_init
    addl    (%rsp,%rcx,4), %r9d
    decl    %ecx
    decl    %edx
    jmp     .Lcsi_sum_high

.Lcsi_sum_low_init:
    xorl    %r10d, %r10d            # 低半部分和
    xorl    %ecx, %ecx
    movl    %r8d, %edx
.Lcsi_sum_low:
    testl   %edx, %edx
    jz      .Lcsi_compare
    addl    (%rsp,%rcx,4), %r10d
    incl    %ecx
    decl    %edx
    jmp     .Lcsi_sum_low

.Lcsi_compare:
    cmpl    %r10d, %r9d
    jne     .Lcsi_next
    incl    %r11d
.Lcsi_next:
    incl    %r12d
    jmp     .Lcsi_loop

.Lcsi_done:
    movl    %r11d, %eax
    addq    $64, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   countSymmetricIntegers, .-countSymmetricIntegers

    .section .note.GNU-stack,"",@progbits