; LeetCode 1005. Maximize Sum Of Array After K Negations
; int largestSumAfterKNegations(int *nums, int numsSize, int k)
; 值域只有 -100..100，用计数数组从最小的负数开始翻转，剩余的 k 只需看奇偶。
;
; System V AMD64 ABI

default rel

section .bss
align 4
kn_cnt:
    resd 201

section .text
global largestSumAfterKNegations
largestSumAfterKNegations:
    lea     r8, [rel kn_cnt]
    mov     r11d, edx
    xor     ecx, ecx
.clr:
    mov     dword [r8 + rcx * 4], 0
    inc     ecx
    cmp     ecx, 201
    jl      .clr
    xor     ecx, ecx
    xor     r9d, r9d
.cnt:
    cmp     ecx, esi
    jge     .neg_setup
    mov     eax, dword [rdi + rcx * 4]
    add     r9d, eax
    mov     edx, eax
    add     edx, 100
    inc     dword [r8 + rdx * 4]
    inc     ecx
    jmp     .cnt
.neg_setup:
    mov     ecx, -100
.neg:
    cmp     ecx, 0
    jge     .parity
    mov     edx, ecx
    add     edx, 100
    mov     eax, dword [r8 + rdx * 4]
    test    eax, eax
    jz      .next_v
    mov     r10d, eax
    cmp     r10d, r11d
    jle     .have_m
    mov     r10d, r11d
.have_m:
    sub     r11d, r10d
    sub     dword [r8 + rdx * 4], r10d
    mov     eax, ecx
    neg     eax
    add     eax, eax
    imul    eax, r10d
    add     r9d, eax
    mov     edx, ecx
    neg     edx
    add     edx, 100
    add     dword [r8 + rdx * 4], r10d
.next_v:
    inc     ecx
    jmp     .neg
.parity:
    test    r11d, 1
    jz      .done
    mov     ecx, 0
.find_min:
    cmp     ecx, 101
    jge     .done
    mov     edx, ecx
    add     edx, 100
    cmp     dword [r8 + rdx * 4], 0
    jne     .got_min
    inc     ecx
    jmp     .find_min
.got_min:
    add     ecx, ecx
    sub     r9d, ecx
.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
