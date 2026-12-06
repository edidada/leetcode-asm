; LeetCode 1387. Sort Integers by The Power Value
; int getKth(int lo, int hi, int k)
; 对 [lo, hi] 中每个数计算 Collatz 步数（power），
; 然后按 (power, 数值) 排序，返回第 k 小的数。
;
; System V AMD64 ABI: edi = lo, esi = hi, edx = k

default rel

section .bss
align 4
power_values:
    resd 1024
power_counts:
    resd 1024

section .text
global getKth
getKth:
    push    rbx
    push    r12
    push    r13

    lea     r8, [rel power_values]
    lea     r9, [rel power_counts]
    mov     r10d, edi               ; 当前数值
    mov     r11d, esi               ; hi
    mov     r12d, edx               ; k
    xor     ecx, ecx

.compute:
    cmp     r10d, r11d
    jg      .compute_done
    mov     dword [r8 + rcx*4], r10d

    mov     eax, r10d
    xor     edx, edx                ; 步数
.collatz:
    cmp     eax, 1
    je      .store_power
    inc     edx
    test    eax, 1
    jz      .even
    lea     eax, [rax + rax*2 + 1]  ; 3x + 1
    jmp     .collatz
.even:
    shr     eax, 1
    jmp     .collatz

.store_power:
    mov     dword [r9 + rcx*4], edx
    inc     ecx
    inc     r10d
    jmp     .compute

.compute_done:
    mov     ebx, ecx                ; 元素个数
    xor     edx, edx                ; 已选出的个数

.select_outer:
    cmp     edx, r12d
    jge     .select_done
    mov     r13d, edx               ; 当前最优下标
    lea     esi, [rdx + 1]
.select_inner:
    cmp     esi, ebx
    jge     .select_after
    mov     eax, dword [r9 + rsi*4]
    mov     ecx, dword [r9 + r13*4]
    cmp     eax, ecx
    jl      .better
    jg      .select_next
    mov     eax, dword [r8 + rsi*4]
    cmp     eax, dword [r8 + r13*4]
    jge     .select_next
.better:
    mov     r13d, esi
.select_next:
    inc     esi
    jmp     .select_inner

.select_after:
    cmp     r13d, edx
    je      .select_next_i
    mov     eax, dword [r8 + rdx*4]
    mov     ecx, dword [r8 + r13*4]
    mov     dword [r8 + rdx*4], ecx
    mov     dword [r8 + r13*4], eax
    mov     eax, dword [r9 + rdx*4]
    mov     ecx, dword [r9 + r13*4]
    mov     dword [r9 + rdx*4], ecx
    mov     dword [r9 + r13*4], eax
.select_next_i:
    inc     edx
    jmp     .select_outer

.select_done:
    mov     eax, dword [r8 + r12*4 - 4]
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
