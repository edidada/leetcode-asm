# LeetCode 2212. Maximum Points in an Archery Competition
# int *maximumBobPoints(int numArrows, int *aliceArrows, int aliceArrowsSize,
#                       int *returnSize)
# 一共 12 个计分区间，直接枚举 0..4095 的位掩码：想拿下第 i 区，Bob 至少
# 需要 aliceArrows[i] + 1 支箭。选出总箭数不超过 numArrows 且得分最高的
# 方案，剩下用不完的箭全部塞进已经拿下的区间（不影响胜负）。
#
# System V AMD64 ABI: edi = numArrows, rsi = aliceArrows,
#                     edx = aliceArrowsSize, rcx = returnSize

    .text
    .globl  maximumBobPoints
    .type   maximumBobPoints, @function
maximumBobPoints:
    pushq   %rbx
    pushq   %r12

    movq    %rcx, %r10              # returnSize
    movl    %edi, %r11d             # numArrows
    xorl    %r8d, %r8d              # 最佳得分
    xorl    %r9d, %r9d              # 最佳掩码
    xorl    %ecx, %ecx              # 掩码

.Lmb_mask_loop:
    xorl    %eax, %eax              # 需要的箭数
    xorl    %edx, %edx              # 得分
    xorl    %ebx, %ebx              # 区间号
.Lmb_sections:
    cmpl    $12, %ebx
    jge     .Lmb_mask_done
    btl     %ebx, %ecx
    jnc     .Lmb_next_bit
    movl    (%rsi,%rbx,4), %edi
    incl    %edi
    addl    %edi, %eax              # cost += alice[i] + 1
    addl    %ebx, %edx              # score += i
.Lmb_next_bit:
    incl    %ebx
    jmp     .Lmb_sections
.Lmb_mask_done:
    cmpl    %r11d, %eax
    ja      .Lmb_next_mask
    cmpl    %r8d, %edx
    jbe     .Lmb_next_mask
    movl    %edx, %r8d
    movl    %ecx, %r9d
.Lmb_next_mask:
    incl    %ecx
    cmpl    $4096, %ecx
    jl      .Lmb_mask_loop

    # 构造结果
    leaq    aa_out(%rip), %r12
    xorl    %eax, %eax
.Lmb_zero:
    cmpl    $12, %eax
    jge     .Lmb_zero_done
    movl    $0, (%r12,%rax,4)
    incl    %eax
    jmp     .Lmb_zero
.Lmb_zero_done:
    xorl    %ebx, %ebx              # 区间号
    xorl    %edi, %edi              # 已用箭数
.Lmb_build:
    cmpl    $12, %ebx
    jge     .Lmb_build_done
    btl     %ebx, %r9d
    jnc     .Lmb_skip_build
    movl    (%rsi,%rbx,4), %eax
    incl    %eax
    movl    %eax, (%r12,%rbx,4)
    addl    %eax, %edi
.Lmb_skip_build:
    incl    %ebx
    jmp     .Lmb_build
.Lmb_build_done:
    movl    %r11d, %eax
    subl    %edi, %eax              # 剩余箭数
    testl   %eax, %eax
    jz      .Lmb_no_left
    movl    %r9d, %edx
    testl   %edx, %edx
    jz      .Lmb_dump_first
    bsfl    %edx, %ecx
    addl    %eax, (%r12,%rcx,4)
    jmp     .Lmb_no_left
.Lmb_dump_first:
    addl    %eax, (%r12)            # 一个区都没赢：全放进 0 区（0 分）
.Lmb_no_left:
    movq    %r12, %rax
    movl    $12, (%r10)
    popq    %r12
    popq    %rbx
    ret
    .size   maximumBobPoints, .-maximumBobPoints

    .bss
    .align  4
aa_out:
    .zero   48

    .section .note.GNU-stack,"",@progbits