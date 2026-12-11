# LeetCode 2293. Min Max Game
# int minMaxGame(int *nums, int numsSize)
# 按题意原地模拟：每轮长度减半，偶数下标取 min，奇数下标取 max。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  minMaxGame
    .type   minMaxGame, @function
minMaxGame:
    movl    %esi, %r8d              # 当前长度

.Lmmg_round:
    cmpl    $1, %r8d
    jle     .Lmmg_done
    movl    $0, %r9d                # 新数组下标 i
    movl    %r8d, %r10d
    shrl    $1, %r10d               # 新长度

.Lmmg_pair:
    cmpl    %r10d, %r9d
    jge     .Lmmg_next_round
    movl    %r9d, %ecx
    addl    %ecx, %ecx              # 2*i
    movl    (%rdi,%rcx,4), %eax
    movl    4(%rdi,%rcx,4), %edx

    testl   $1, %r9d
    jnz     .Lmmg_take_max
    cmpl    %edx, %eax              # 偶数下标取较小值
    jle     .Lmmg_store
    movl    %edx, %eax
    jmp     .Lmmg_store
.Lmmg_take_max:
    cmpl    %edx, %eax              # 奇数下标取较大值
    jge     .Lmmg_store
    movl    %edx, %eax
.Lmmg_store:
    movl    %eax, (%rdi,%r9,4)
    incl    %r9d
    jmp     .Lmmg_pair

.Lmmg_next_round:
    shrl    $1, %r8d
    jmp     .Lmmg_round

.Lmmg_done:
    movl    (%rdi), %eax
    ret
    .size   minMaxGame, .-minMaxGame

    .section .note.GNU-stack,"",@progbits