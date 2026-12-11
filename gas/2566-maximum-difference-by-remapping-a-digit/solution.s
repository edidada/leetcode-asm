# LeetCode 2566. Maximum Difference by Remapping a Digit
# int minMaxDifference(int num)
# 把 num 拆成十进制数字：
#   最大数：把从最高位开始第一个不是 9 的数字全部替换为 9；
#   最小数：把从最高位开始第一个不是 0 的数字全部替换为 0。
# 两者之差即为答案。
#
# System V AMD64 ABI: edi = num, 返回值 eax

    .text
    .globl  minMaxDifference
    .type   minMaxDifference, @function
minMaxDifference:
    subq    $40, %rsp               # 数字缓冲区
    movl    %edi, %eax
    leaq    (%rsp), %r8
    xorl    %ecx, %ecx              # 位数
    movl    $10, %r9d
.Lmm_conv:
    xorl    %edx, %edx
    divl    %r9d
    addb    $48, %dl                # '0'
    movb    %dl, (%r8,%rcx)         # 低位在前
    incl    %ecx
    testl   %eax, %eax
    jnz     .Lmm_conv

    # 找最大数要替换的数字：从最高位扫描第一个 != '9'
    movl    $-1, %r10d
    movl    %ecx, %edx
    decl    %edx
.Lmm_fm:
    movzbl  (%r8,%rdx), %eax
    cmpb    $57, %al                # '9'
    jne     .Lmm_fm_hit
    decl    %edx
    jns     .Lmm_fm
    jmp     .Lmm_fm_done
.Lmm_fm_hit:
    movl    %eax, %r10d
.Lmm_fm_done:
    # 找最小数要替换的数字：从最高位扫描第一个 != '0'
    movl    $-1, %r11d
    movl    %ecx, %edx
    decl    %edx
.Lmm_fn:
    movzbl  (%r8,%rdx), %eax
    cmpb    $48, %al                # '0'
    jne     .Lmm_fn_hit
    decl    %edx
    jns     .Lmm_fn
    jmp     .Lmm_fn_done
.Lmm_fn_hit:
    movl    %eax, %r11d
.Lmm_fn_done:
    # 计算最大值
    xorl    %eax, %eax
    movl    $1, %r9d
    xorl    %edx, %edx
.Lmm_maxloop:
    cmpl    %ecx, %edx
    jge     .Lmm_maxdone
    movzbl  (%r8,%rdx), %esi
    cmpl    %r10d, %esi
    jne     .Lmm_mx_keep
    movl    $57, %esi               # '9'
.Lmm_mx_keep:
    subl    $48, %esi               # '0'
    imull   %r9d, %esi
    addl    %esi, %eax
    imull   $10, %r9d
    incl    %edx
    jmp     .Lmm_maxloop
.Lmm_maxdone:
    movl    %eax, %r10d             # 最大值
    # 计算最小值
    xorl    %eax, %eax
    movl    $1, %r9d
    xorl    %edx, %edx
.Lmm_minloop:
    cmpl    %ecx, %edx
    jge     .Lmm_mindone
    movzbl  (%r8,%rdx), %esi
    cmpl    %r11d, %esi
    jne     .Lmm_mn_keep
    movl    $48, %esi               # '0'
.Lmm_mn_keep:
    subl    $48, %esi
    imull   %r9d, %esi
    addl    %esi, %eax
    imull   $10, %r9d
    incl    %edx
    jmp     .Lmm_minloop
.Lmm_mindone:
    subl    %eax, %r10d
    movl    %r10d, %eax
    addq    $40, %rsp
    ret
    .size   minMaxDifference, .-minMaxDifference

    .section .note.GNU-stack,"",@progbits