# LeetCode 2027. Minimum Moves to Convert String
# int minimumMoves(char *s)
# 贪心：遇到 X 就用一次操作覆盖当前位置及后两个字符，然后跳过 3 个位置。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  minimumMoves
    .type   minimumMoves, @function
minimumMoves:
    xorl    %esi, %esi
.Lmm_find_end:
    cmpb    $0, (%rdi,%rsi)
    je      .Lmm_scan_start
    incl    %esi
    jmp     .Lmm_find_end

.Lmm_scan_start:
    xorl    %eax, %eax              # 操作次数
    xorl    %ecx, %ecx              # 下标

.Lmm_loop:
    cmpl    %esi, %ecx
    jge     .Lmm_done
    cmpb    $88, (%rdi,%rcx)        # 'X'
    jne     .Lmm_next
    incl    %eax
    addl    $3, %ecx
    jmp     .Lmm_loop

.Lmm_next:
    incl    %ecx
    jmp     .Lmm_loop

.Lmm_done:
    ret
    .size   minimumMoves, .-minimumMoves

    .section .note.GNU-stack,"",@progbits