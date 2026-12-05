; LeetCode 2347. Best Poker Hand
; char *bestHand(int *ranks, int ranksSize, char *suits, int suitsSize)
; 先判断是否同花；否则统计每个点数的出现次数：出现 3 次及以上为
; Three of a Kind，出现 2 次为 Pair，其余为 High Card。
;
; System V AMD64 ABI: rdi = ranks, esi = ranksSize, rdx = suits, ecx = suitsSize

default rel

section .rodata
hand_flush:  db "Flush", 0
hand_three:  db "Three of a Kind", 0
hand_pair:   db "Pair", 0
hand_high:   db "High Card", 0

section .bss
poker_rank_counts:
    resb 14

section .text
global bestHand
bestHand:
    lea     r8, [rel poker_rank_counts]
    xor     eax, eax
.zero:
    cmp     eax, 14
    jge     .flush
    mov     byte [r8 + rax], 0
    inc     eax
    jmp     .zero

.flush:
    mov     al, byte [rdx]          ; 第一张牌的花色
    mov     ecx, 1
.flush_loop:
    cmp     ecx, esi
    jge     .flush_yes
    cmp     byte [rdx + rcx], al
    jne     .count_ranks
    inc     ecx
    jmp     .flush_loop
.flush_yes:
    lea     rax, [rel hand_flush]
    ret

.count_ranks:
    xor     ecx, ecx
.count_loop:
    cmp     ecx, esi
    jge     .scan
    mov     eax, dword [rdi + rcx*4]
    inc     byte [r8 + rax]
    inc     ecx
    jmp     .count_loop

.scan:
    xor     r9d, r9d                ; 最大出现次数
    xor     r10d, r10d              ; 是否存在对子
    mov     ecx, 1
.scan_loop:
    cmp     ecx, 13
    jg      .decide
    movzx   eax, byte [r8 + rcx]
    cmp     eax, r9d
    jle     .pair_check
    mov     r9d, eax
.pair_check:
    cmp     eax, 2
    jne     .scan_next
    mov     r10d, 1
.scan_next:
    inc     ecx
    jmp     .scan_loop

.decide:
    cmp     r9d, 3
    jge     .three
    test    r10d, r10d
    jnz     .pair
    lea     rax, [rel hand_high]
    ret
.three:
    lea     rax, [rel hand_three]
    ret
.pair:
    lea     rax, [rel hand_pair]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
