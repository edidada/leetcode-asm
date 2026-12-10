# LeetCode 55. Jump Game
# int canJump(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# 贪心维护可到达的最远下标

    .text
    .globl  canJump
    .type   canJump, @function
canJump:
    xorl    %ecx, %ecx              # i = 0
    xorl    %r8d, %r8d              # 最远可达
.Ljg_loop:
    cmpl    %esi, %ecx
    jge     .Ljg_yes
    cmpl    %r8d, %ecx
    jg      .Ljg_no                 # 当前位置不可达
    movl    (%rdi,%rcx,4), %eax
    addl    %ecx, %eax
    cmpl    %r8d, %eax
    jle     .Ljg_next
    movl    %eax, %r8d
.Ljg_next:
    incl    %ecx
    jmp     .Ljg_loop
.Ljg_yes:
    movl    $1, %eax
    ret
.Ljg_no:
    xorl    %eax, %eax
    ret
    .size   canJump, .-canJump

    .section .note.GNU-stack,"",@progbits