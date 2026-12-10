# LeetCode 1798. Maximum Number of Consecutive Values You Can Make
# int getMaximumConsecutive(int *coins, int coinsSize)
# 硬币值不超过 40000，用计数排序得到升序序列。
# 维护当前能连续构造的区间 [0, reach]：
#   若下一枚硬币 x 不大于 reach + 1，则区间扩展为 [0, reach + x]；否则出现断层，停止。
# 可构造的连续值个数为 reach + 1。
#
# System V AMD64 ABI: rdi = coins, esi = coinsSize, 返回值 eax

    .text
    .globl  getMaximumConsecutive
    .type   getMaximumConsecutive, @function
getMaximumConsecutive:
    leaq    consec_count(%rip), %r8
    xorl    %ecx, %ecx
.Lgc_zero:
    cmpl    $40001, %ecx
    jge     .Lgc_count_init
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lgc_zero

.Lgc_count_init:
    xorl    %ecx, %ecx
.Lgc_count:
    cmpl    %esi, %ecx
    jge     .Lgc_greedy_init
    movl    (%rdi,%rcx,4), %eax
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lgc_count

.Lgc_greedy_init:
    xorl    %eax, %eax              # reach = 0
    movl    $1, %ecx                # 当前硬币值
.Lgc_greedy_value:
    cmpl    $40000, %ecx
    jg      .Lgc_done
    movl    (%r8,%rcx,4), %edx      # 该面值的硬币数量
.Lgc_greedy_coin:
    testl   %edx, %edx
    jz      .Lgc_next_value
    movl    %eax, %r9d
    incl    %r9d                    # reach + 1
    cmpl    %r9d, %ecx
    jg      .Lgc_done
    addl    %ecx, %eax
    decl    %edx
    jmp     .Lgc_greedy_coin
.Lgc_next_value:
    incl    %ecx
    jmp     .Lgc_greedy_value

.Lgc_done:
    incl    %eax
    ret
    .size   getMaximumConsecutive, .-getMaximumConsecutive

    .bss
    .align  4
consec_count:
    .zero   160004

    .section .note.GNU-stack,"",@progbits