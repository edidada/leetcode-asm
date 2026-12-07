; LeetCode 2869. Minimum Operations to Collect Elements
; int minOperationsCollect(int *nums, int numsSize, int k)
; 操作只能从数组末尾取元素，因此从后往前扫描，直到 1..k 都出现过。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

default rel

section .bss
align 4
collect_seen:
    resd 64

section .text
global minOperationsCollect
minOperationsCollect:
    lea     r8, [rel collect_seen]
    xor     ecx, ecx
.zero:
    cmp     ecx, edx
    jg      .init
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero

.init:
    xor     eax, eax                ; 操作次数
    xor     r9d, r9d                ; 已收集个数
    mov     ecx, esi
    dec     ecx                     ; 从末尾开始

.loop:
    test    ecx, ecx
    js      .done
    inc     eax
    mov     r10d, dword [rdi + rcx*4]
    cmp     r10d, 1
    jl      .next
    cmp     r10d, edx
    jg      .next                   ; 不在 1..k 中
    cmp     dword [r8 + r10*4], 0
    jne     .next
    mov     dword [r8 + r10*4], 1
    inc     r9d
    cmp     r9d, edx
    jge     .done
.next:
    dec     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
