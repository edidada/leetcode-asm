; LeetCode 1798. Maximum Number of Consecutive Values You Can Make
; int getMaximumConsecutive(int *coins, int coinsSize)
; 硬币值不超过 40000，用计数排序得到升序序列。
; 维护当前能连续构造的区间 [0, reach]：
;   若下一枚硬币 x <= reach + 1，则区间扩展为 [0, reach + x]；否则出现断层，停止。
; 可构造的连续值个数为 reach + 1。
;
; System V AMD64 ABI: rdi = coins, esi = coinsSize, 返回值 eax

default rel

section .bss
align 4
consec_count:
    resd 40001

section .text
global getMaximumConsecutive
getMaximumConsecutive:
    lea     r8, [rel consec_count]
    xor     ecx, ecx
.zero:
    cmp     ecx, 40001
    jge     .count_init
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero

.count_init:
    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .greedy_init
    mov     eax, dword [rdi + rcx*4]
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count

.greedy_init:
    xor     eax, eax                 ; reach = 0
    mov     ecx, 1                   ; 当前硬币值
.greedy_value:
    cmp     ecx, 40000
    jg      .done
    mov     edx, dword [r8 + rcx*4]  ; 该面值的硬币数量
.greedy_coin:
    test    edx, edx
    jz      .next_value
    mov     r9d, eax
    inc     r9d                      ; reach + 1
    cmp     ecx, r9d
    jg      .done
    add     eax, ecx
    dec     edx
    jmp     .greedy_coin
.next_value:
    inc     ecx
    jmp     .greedy_value

.done:
    inc     eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
