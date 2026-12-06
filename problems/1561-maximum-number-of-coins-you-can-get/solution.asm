; LeetCode 1561. Maximum Number of Coins You Can Get
; int maxCoins(int *piles, int pilesSize)
; 把牌堆从小到大排序，最小的 n/3 堆分给 Bob；剩下部分从 n/3 开始隔一个取一个，
; 就是每组三元组中的第二大值。用计数排序实现，值域为 1..10000。
;
; System V AMD64 ABI: rdi = piles, esi = pilesSize

default rel

section .bss
maxcoins_count:
    resd 10001

section .text
global maxCoins
maxCoins:
    push    rbx
    lea     r8, [rel maxcoins_count]
    xor     ecx, ecx
.zero:
    cmp     ecx, 10001
    jge     .count_init
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero

.count_init:
    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .threshold
    mov     eax, dword [rdi + rcx*4]
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count

.threshold:
    mov     eax, esi
    xor     edx, edx
    mov     ecx, 3
    div     ecx
    mov     r11d, eax               ; threshold = n / 3
    xor     ecx, ecx                ; 当前值
    xor     r9d, r9d                ; 全局位置
    xor     r10d, r10d              ; 答案
.walk:
    cmp     ecx, 10001
    jge     .done
    mov     ebx, dword [r8 + rcx*4]
    test    ebx, ebx
    jz      .next_value
.repeat:
    cmp     r9d, r11d
    jl      .skip
    mov     eax, r9d
    sub     eax, r11d
    test    eax, 1
    jnz     .skip
    add     r10d, ecx
.skip:
    inc     r9d
    dec     ebx
    jnz     .repeat
.next_value:
    inc     ecx
    jmp     .walk

.done:
    mov     eax, r10d
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
