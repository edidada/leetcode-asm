# LeetCode 780. Reaching Points
# int reachingPoints(int sx, int sy, int tx, int ty)
#
# 反向取模：不断把较大的坐标折回「最小且不小于起点」的值；
# 一侧等于起点时检查另一侧差值能否整除。
#
# System V AMD64 ABI: edi = sx, esi = sy, edx = tx, ecx = ty, 返回值 eax

    .text
    .globl  reachingPoints
    .type   reachingPoints, @function
reachingPoints:
.Lrp_loop:
    cmpq    %rdi, %rdx
    jl      .Lrp_no
    cmpq    %rsi, %rcx
    jl      .Lrp_no
    cmpq    %rdi, %rdx
    je      .Lrp_txeq
    cmpq    %rsi, %rcx
    je      .Lrp_tyeq

    cmpq    %rcx, %rdx
    je      .Lrp_no
    jl      .Lrp_suby
    movq    %rdx, %rax
    subq    %rdi, %rax
    xorl    %edx, %edx
    divq    %rcx                    # rdx = 余数
    addq    %rdi, %rdx              # tx = sx + 余数
    jmp     .Lrp_loop
.Lrp_suby:
    movq    %rdx, %r9               # 保存 tx（div 会覆盖 rdx）
    movq    %rcx, %rax
    subq    %rsi, %rax
    xorl    %edx, %edx
    divq    %r9
    movq    %rdx, %rcx
    addq    %rsi, %rcx              # ty = sy + 余数
    movq    %r9, %rdx               # 恢复 tx
    jmp     .Lrp_loop

.Lrp_txeq:
    movq    %rcx, %rax
    subq    %rsi, %rax
    movq    %rdi, %r8
    xorl    %edx, %edx
    divq    %r8
    testq   %rdx, %rdx
    jz      .Lrp_yes
.Lrp_no:
    xorl    %eax, %eax
    ret
.Lrp_tyeq:
    movq    %rdx, %rax
    subq    %rdi, %rax
    movq    %rsi, %r8
    xorl    %edx, %edx
    divq    %r8
    testq   %rdx, %rdx
    jz      .Lrp_yes
    jmp     .Lrp_no
.Lrp_yes:
    movl    $1, %eax
    ret
    .size   reachingPoints, .-reachingPoints

    .section .note.GNU-stack,"",@progbits
