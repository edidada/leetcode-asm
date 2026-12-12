# LeetCode 777. Swap Adjacent in LR String
# int canTransform(char *start, char *result)
#
# XL->LX 让 L 只能左移；RX->XR 让 R 只能右移。
# 因此去掉 X 后两串必须完全相同，且对应位置上 L 的起点下标不小于终点下标、R 的起点不大于终点。
#
# System V AMD64 ABI: rdi = start, rsi = result, 返回值 eax

    .text
    .globl  canTransform
    .type   canTransform, @function
canTransform:
    xorl    %eax, %eax              # i
    xorl    %ecx, %ecx              # j
.Lct_loop:
    # 跳过 X
.Lct_skp:
    cmpb    $0, (%rdi,%rax)
    je      .Lct_skp_done
    cmpb    $88, (%rdi,%rax)        # 'X'
    jne     .Lct_skp_done
    incq    %rax
    jmp     .Lct_skp
.Lct_skp_done:
.Lct_skq:
    cmpb    $0, (%rsi,%rcx)
    je      .Lct_skq_done
    cmpb    $88, (%rsi,%rcx)        # 'X'
    jne     .Lct_skq_done
    incq    %rcx
    jmp     .Lct_skq
.Lct_skq_done:
    movzbl  (%rdi,%rax), %edx
    movzbl  (%rsi,%rcx), %r8d
    cmpb    %r8b, %dl
    jne     .Lct_no
    testb   %dl, %dl
    jz      .Lct_yes
    cmpb    $76, %dl                # 'L'
    jne     .Lct_isr
    cmpl    %eax, %ecx
    ja      .Lct_no                 # L 不能右移
    jmp     .Lct_adv
.Lct_isr:
    cmpl    %eax, %ecx
    jb      .Lct_no                 # R 不能左移
.Lct_adv:
    incq    %rax
    incq    %rcx
    jmp     .Lct_loop
.Lct_yes:
    movl    $1, %eax
    ret
.Lct_no:
    xorl    %eax, %eax
    ret
    .size   canTransform, .-canTransform

    .section .note.GNU-stack,"",@progbits
