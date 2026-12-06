; LeetCode 1860. Incremental Memory Leak
; int *memLeak(int memory1, int memory2, int *returnSize)
; 按秒模拟：第 i 秒把 i 位分配给剩余内存较多的内存条，
; 相等时分配给 memory1。两块都分配不下时返回当前状态。
;
; System V AMD64 ABI: edi = memory1, esi = memory2, rdx = returnSize

default rel

section .bss
align 4
ml_result:
    resd 3

section .text
global memLeak
memLeak:
    lea     r8, [rel ml_result]
    mov     eax, edi                ; memory1
    mov     ecx, esi                ; memory2
    mov     r9d, 1                  ; 当前秒数

.loop:
    cmp     eax, ecx
    jl      .try_second
    cmp     eax, r9d
    jl      .done
    sub     eax, r9d
    jmp     .next
.try_second:
    cmp     ecx, r9d
    jl      .done
    sub     ecx, r9d
.next:
    inc     r9d
    jmp     .loop

.done:
    mov     dword [r8], eax
    mov     dword [r8 + 4], ecx
    mov     dword [r8 + 8], r9d
    mov     dword [rdx], 3
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
