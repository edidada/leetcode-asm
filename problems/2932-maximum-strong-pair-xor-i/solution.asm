; LeetCode 2932. Maximum Strong Pair XOR I
; int maximumStrongPairXor(int *nums, int numsSize)
; 枚举所有数对，若 |a - b| <= min(a, b) 则用 a ^ b 更新最大值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maximumStrongPairXor
maximumStrongPairXor:
    xor     eax, eax                ; best = 0
    xor     ecx, ecx                ; i = 0

.outer:
    lea     edx, [rcx + 1]          ; j = i + 1

.inner:
    cmp     edx, esi
    jge     .next_i
    mov     r8d, dword [rdi + rcx*4]
    mov     r9d, dword [rdi + rdx*4]

    mov     r10d, r8d
    sub     r10d, r9d
    mov     r11d, r10d
    sar     r11d, 31
    xor     r10d, r11d
    sub     r10d, r11d              ; |a - b|

    mov     r11d, r8d
    cmp     r11d, r9d
    jle     .have_min
    mov     r11d, r9d
.have_min:
    cmp     r10d, r11d
    jg      .next_j

    mov     r10d, r8d
    xor     r10d, r9d
    cmp     r10d, eax
    jle     .next_j
    mov     eax, r10d

.next_j:
    inc     edx
    jmp     .inner

.next_i:
    inc     ecx
    cmp     ecx, esi
    jl      .outer
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
