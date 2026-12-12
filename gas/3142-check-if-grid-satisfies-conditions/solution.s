# LeetCode 3142. Check if Grid Satisfies Conditions
# bool satisfiesConditions(int **grid, int gridSize, int *gridColSize)
# 对每个格子检查：若下方存在则必须相等；若右方存在则必须不相等。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, 返回值 al

    .text
    .globl  satisfiesConditions
    .type   satisfiesConditions, @function
satisfiesConditions:
    movl    (%rdx), %r8d            # n = 列数
    xorl    %ecx, %ecx              # i = 行
.Lsc_i:
    cmpl    %esi, %ecx
    jge     .Lsc_yes
    movq    (%rdi,%rcx,8), %r9      # 第 i 行
    xorl    %edx, %edx              # j = 列
.Lsc_j:
    cmpl    %r8d, %edx
    jge     .Lsc_next_i
    movl    (%r9,%rdx,4), %eax
    # 与下方比较
    leal    1(%rcx), %r10d
    cmpl    %esi, %r10d
    jge     .Lsc_right
    movq    (%rdi,%r10,8), %r11
    cmpl    (%r11,%rdx,4), %eax
    jne     .Lsc_no
.Lsc_right:
    # 与右方比较
    leal    1(%rdx), %r11d
    cmpl    %r8d, %r11d
    jge     .Lsc_next_j
    cmpl    (%r9,%r11,4), %eax
    je      .Lsc_no
.Lsc_next_j:
    incl    %edx
    jmp     .Lsc_j
.Lsc_next_i:
    incl    %ecx
    jmp     .Lsc_i
.Lsc_yes:
    movl    $1, %eax
    ret
.Lsc_no:
    xorl    %eax, %eax
    ret
    .size   satisfiesConditions, .-satisfiesConditions

    .section .note.GNU-stack,"",@progbits