# LeetCode 2379. Minimum Recolors to Get K Consecutive Black Blocks
# int minimumRecolors(char *blocks, int k)
# 在长度为 k 的滑动窗口内统计白色块 W 的数量，取最小值。
#
# System V AMD64 ABI: rdi = blocks, esi = k, 返回值 eax

    .text
    .globl  minimumRecolors
    .type   minimumRecolors, @function
minimumRecolors:
    xorl    %r8d, %r8d              # blocks 长度
.Lmrc_len:
    cmpb    $0, (%rdi,%r8)
    je      .Lmrc_len_done
    incl    %r8d
    jmp     .Lmrc_len

.Lmrc_len_done:
    testl   %r8d, %r8d
    jz      .Lmrc_zero_ret

    xorl    %ecx, %ecx              # 窗口右边界 / 下标
    xorl    %eax, %eax              # 首个窗口内的白块数

.Lmrc_first:
    cmpl    %esi, %ecx
    jge     .Lmrc_first_done
    cmpl    %r8d, %ecx
    jge     .Lmrc_first_done
    cmpb    $87, (%rdi,%rcx)        # 'W'
    jne     .Lmrc_f_next
    incl    %eax
.Lmrc_f_next:
    incl    %ecx
    jmp     .Lmrc_first

.Lmrc_first_done:
    movl    %eax, %r9d              # best

.Lmrc_slide:
    cmpl    %r8d, %ecx
    jge     .Lmrc_done
    movl    %ecx, %edx
    subl    %esi, %edx              # 离开窗口的位置
    cmpb    $87, (%rdi,%rdx)
    jne     .Lmrc_add
    decl    %eax
.Lmrc_add:
    cmpb    $87, (%rdi,%rcx)
    jne     .Lmrc_update
    incl    %eax
.Lmrc_update:
    cmpl    %r9d, %eax
    jge     .Lmrc_s_next
    movl    %eax, %r9d
.Lmrc_s_next:
    incl    %ecx
    jmp     .Lmrc_slide

.Lmrc_done:
    movl    %r9d, %eax
    ret

.Lmrc_zero_ret:
    xorl    %eax, %eax
    ret
    .size   minimumRecolors, .-minimumRecolors

    .section .note.GNU-stack,"",@progbits