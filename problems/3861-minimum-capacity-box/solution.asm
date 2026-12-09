; LeetCode 3861. Minimum Capacity Box
; int minimumIndex(int *capacity, int capacitySize, int itemSize)
; 线性扫描：容量够就比，容量更小则更新答案，相同容量保留更小下标。
;
; System V AMD64 ABI: rdi = capacity, esi = capacitySize, edx = itemSize

default rel

section .text
global minimumIndex
minimumIndex:
    mov     r8d, -1                 ; 答案下标
    mov     r9d, 0x7fffffff         ; 当前最小容量
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, [rdi + rcx*4]
    cmp     eax, edx
    jl      .next
    cmp     eax, r9d
    jge     .next
    mov     r9d, eax
    mov     r8d, ecx
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits