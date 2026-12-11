# LeetCode 2498. Frog Jump II
# int maxJump(int *stones, int stonesSize)
# 最优策略是隔一个石头跳一次。答案为第一段的长度与所有
# stones[i] - stones[i-2]（i >= 2）中的最大值。
#
# System V AMD64 ABI: rdi = stones, esi = stonesSize, 返回值 eax

    .text
    .globl  maxJump
    .type   maxJump, @function
maxJump:
    movl    4(%rdi), %eax
    subl    (%rdi), %eax            # stones[1] - stones[0]
    movl    $2, %ecx
.Lmj_loop:
    cmpl    %esi, %ecx
    jge     .Lmj_done
    movl    (%rdi,%rcx,4), %edx
    subl    -8(%rdi,%rcx,4), %edx
    cmpl    %eax, %edx
    jle     .Lmj_next
    movl    %edx, %eax
.Lmj_next:
    incl    %ecx
    jmp     .Lmj_loop
.Lmj_done:
    ret
    .size   maxJump, .-maxJump

    .section .note.GNU-stack,"",@progbits