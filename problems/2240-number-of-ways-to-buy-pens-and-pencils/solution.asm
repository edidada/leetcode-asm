; LeetCode 2240. Number of Ways to Buy Pens and Pencils
; long long waysToBuyPensPencils(int total, int cost1, int cost2)
; 枚举买多少支笔，剩下的钱能买 0..floor(rest / cost2) 支铅笔，
; 方案数为 rest / cost2 + 1，累加即可。
;
; System V AMD64 ABI: edi = total, esi = cost1, edx = cost2

default rel

section .text
global waysToBuyPensPencils
waysToBuyPensPencils:
    mov     r10d, edx               ; cost2
    mov     r11d, esi               ; cost1
    xor     r8d, r8d                ; 笔的数量
    xor     r9d, r9d                ; 方案总数
.loop:
    mov     eax, r8d
    imul    eax, r11d               ; 买笔花费
    cmp     eax, edi
    jg      .done
    mov     ecx, edi
    sub     ecx, eax                ; 剩余的钱
    mov     eax, ecx
    xor     edx, edx
    div     r10d                    ; 最多能买多少支铅笔
    add     r9, rax
    inc     r9                      ; 加 1（买 0 支也算一种）
    inc     r8d
    jmp     .loop
.done:
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
