# LeetCode 1550. Three Consecutive Odds
# bool threeConsecutiveOdds(int *arr, int arrSize)
# 扫描数组，维护当前连续奇数的长度，达到 3 即返回 true。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax (0/1)

    .text
    .globl  threeConsecutiveOdds
    .type   threeConsecutiveOdds, @function
threeConsecutiveOdds:
    xorl    %eax, %eax              # current run length
    xorl    %ecx, %ecx              # i = 0

.Ltc_loop:
    cmpl    %esi, %ecx
    jge     .Ltc_no
    testl   $1, (%rdi,%rcx,4)
    jz      .Ltc_reset
    incl    %eax
    cmpl    $3, %eax
    je      .Ltc_yes
    jmp     .Ltc_next

.Ltc_reset:
    xorl    %eax, %eax

.Ltc_next:
    incl    %ecx
    jmp     .Ltc_loop

.Ltc_no:
    xorl    %eax, %eax
    ret

.Ltc_yes:
    movl    $1, %eax
    ret
    .size   threeConsecutiveOdds, .-threeConsecutiveOdds

    .section .note.GNU-stack,"",@progbits