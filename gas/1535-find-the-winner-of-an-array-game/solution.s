# LeetCode 1535. Find the Winner of an Array Game
# int getWinner(int *arr, int arrSize, int k)
# 维护当前擂主和连胜次数，依次挑战；连胜达到 k 次即返回。
# 若遍历完整个数组仍未达到 k，则当前擂主就是数组最大值。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, edx = k

    .text
    .globl  getWinner
    .type   getWinner, @function
getWinner:
    movl    (%rdi), %r8d            # 当前擂主
    xorl    %r9d, %r9d              # 连胜次数
    movl    $1, %ecx                # 挑战者下标
.Lgw_loop:
    cmpl    %edx, %r9d
    jge     .Lgw_done
    cmpl    %esi, %ecx
    jge     .Lgw_done
    movl    (%rdi,%rcx,4), %eax
    cmpl    %r8d, %eax
    jle     .Lgw_lose
    movl    %eax, %r8d
    movl    $1, %r9d
    jmp     .Lgw_next
.Lgw_lose:
    incl    %r9d
.Lgw_next:
    incl    %ecx
    jmp     .Lgw_loop

.Lgw_done:
    movl    %r8d, %eax
    ret
    .size   getWinner, .-getWinner

    .section .note.GNU-stack,"",@progbits