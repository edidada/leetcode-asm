# LeetCode 2347. Best Poker Hand
# char *bestHand(int *ranks, int ranksSize, char *suits, int suitsSize)
# 先判断是否同花；否则统计每个点数的出现次数：出现 3 次及以上为
# Three of a Kind，出现 2 次为 Pair，其余为 High Card。
#
# System V AMD64 ABI: rdi = ranks, esi = ranksSize, rdx = suits, ecx = suitsSize

    .text
    .globl  bestHand
    .type   bestHand, @function
bestHand:
    leaq    poker_rank_counts(%rip), %r8
    xorl    %eax, %eax
.Lbh_zero:
    cmpl    $14, %eax
    jge     .Lbh_flush
    movb    $0, (%r8,%rax)
    incl    %eax
    jmp     .Lbh_zero

.Lbh_flush:
    movzbl  (%rdx), %eax            # 第一张牌的花色
    movl    $1, %ecx
.Lbh_flush_loop:
    cmpl    %esi, %ecx
    jge     .Lbh_flush_yes
    cmpb    %al, (%rdx,%rcx)
    jne     .Lbh_count_ranks
    incl    %ecx
    jmp     .Lbh_flush_loop
.Lbh_flush_yes:
    leaq    hand_flush(%rip), %rax
    ret

.Lbh_count_ranks:
    xorl    %ecx, %ecx
.Lbh_count_loop:
    cmpl    %esi, %ecx
    jge     .Lbh_scan
    movl    (%rdi,%rcx,4), %eax
    incb    (%r8,%rax)
    incl    %ecx
    jmp     .Lbh_count_loop

.Lbh_scan:
    xorl    %r9d, %r9d              # 最大出现次数
    xorl    %r10d, %r10d            # 是否存在对子
    movl    $1, %ecx
.Lbh_scan_loop:
    cmpl    $13, %ecx
    jg      .Lbh_decide
    movzbl  (%r8,%rcx), %eax
    cmpl    %r9d, %eax
    jle     .Lbh_pair_check
    movl    %eax, %r9d
.Lbh_pair_check:
    cmpl    $2, %eax
    jne     .Lbh_scan_next
    movl    $1, %r10d
.Lbh_scan_next:
    incl    %ecx
    jmp     .Lbh_scan_loop

.Lbh_decide:
    cmpl    $3, %r9d
    jge     .Lbh_three
    testl   %r10d, %r10d
    jnz     .Lbh_pair
    leaq    hand_high(%rip), %rax
    ret
.Lbh_three:
    leaq    hand_three(%rip), %rax
    ret
.Lbh_pair:
    leaq    hand_pair(%rip), %rax
    ret
    .size   bestHand, .-bestHand

    .bss
poker_rank_counts:
    .zero   14

    .section .rodata
hand_flush:
    .asciz  "Flush"
hand_three:
    .asciz  "Three of a Kind"
hand_pair:
    .asciz  "Pair"
hand_high:
    .asciz  "High Card"

    .section .note.GNU-stack,"",@progbits