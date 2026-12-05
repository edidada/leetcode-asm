; LeetCode 2367. Number of Arithmetic Triplets
; int arithmeticTriplets(int *nums, int numsSize, int diff)
; 枚举 i < j < k，检查 nums[j] - nums[i] == diff 且 nums[k] - nums[j] == diff。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = diff

default rel

section .text
global arithmeticTriplets
arithmeticTriplets:
    mov     r11d, edx               ; diff
    xor     eax, eax                ; 计数
    xor     ecx, ecx                ; i
.outer:
    lea     r8d, [rcx + 1]          ; j
.middle:
    cmp     r8d, esi
    jge     .next_i
    mov     r10d, dword [rdi + r8*4]
    sub     r10d, dword [rdi + rcx*4]
    cmp     r10d, r11d
    jne     .next_j

    lea     r9d, [r8 + 1]           ; k
.inner:
    cmp     r9d, esi
    jge     .next_j
    mov     r10d, dword [rdi + r9*4]
    sub     r10d, dword [rdi + r8*4]
    cmp     r10d, r11d
    jne     .next_k
    inc     eax
.next_k:
    inc     r9d
    jmp     .inner

.next_j:
    inc     r8d
    jmp     .middle
.next_i:
    inc     ecx
    cmp     ecx, esi
    jl      .outer
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
