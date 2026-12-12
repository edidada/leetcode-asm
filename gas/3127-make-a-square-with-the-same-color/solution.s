# LeetCode 3127. Make a Square with the Same Color
# bool canMakeSquare(char **grid, int gridSize, int *gridColSize)
# 3x3 矩阵中枚举每个 2x2 方块，统计黑色格子数。
# 若某个 2x2 中黑色数不是 2（即最多只有 1 个异色格子），
# 则最多修改一次就能让四格同色。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, 返回值 al

    .text
    .globl  canMakeSquare
    .type   canMakeSquare, @function
canMakeSquare:
    xorl    %r8d, %r8d              # 2x2 的左上角行
.Lcms_rloop:
    cmpl    $2, %r8d
    jge     .Lcms_no
    xorl    %r9d, %r9d              # 2x2 的左上角列
.Lcms_cloop:
    cmpl    $2, %r9d
    jge     .Lcms_next_r
    xorl    %r10d, %r10d            # 黑色格子数
    xorl    %ecx, %ecx              # dr
.Lcms_dr:
    cmpl    $2, %ecx
    jge     .Lcms_check
    leal    (%r8,%rcx), %eax
    movq    (%rdi,%rax,8), %rax
    xorl    %edx, %edx              # dc
.Lcms_dc:
    cmpl    $2, %edx
    jge     .Lcms_dr_next
    leal    (%r9,%rdx), %r11d
    cmpb    $66, (%rax,%r11)        # 'B'
    jne     .Lcms_dc_next
    incl    %r10d
.Lcms_dc_next:
    incl    %edx
    jmp     .Lcms_dc
.Lcms_dr_next:
    incl    %ecx
    jmp     .Lcms_dr
.Lcms_check:
    cmpl    $2, %r10d
    je      .Lcms_next_c
    movl    $1, %eax
    ret
.Lcms_next_c:
    incl    %r9d
    jmp     .Lcms_cloop
.Lcms_next_r:
    incl    %r8d
    jmp     .Lcms_rloop
.Lcms_no:
    xorl    %eax, %eax
    ret
    .size   canMakeSquare, .-canMakeSquare

    .section .note.GNU-stack,"",@progbits