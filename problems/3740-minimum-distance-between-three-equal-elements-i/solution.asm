; LeetCode 3740. Minimum Distance Between Three Equal Elements I
; int minimumDistance(int *nums, int numsSize)
; 暴力枚举 i < j < k，遇到三个相等元素时用 2 * (k - i) 更新最小距离。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global minimumDistance
minimumDistance:
    mov     eax, 0x7fffffff         ; best = INT_MAX
    xor     r8d, r8d                ; i = 0

.outer_i:
    cmp     r8d, esi
    jge     .finish
    mov     r9d, r8d
    inc     r9d                     ; j = i + 1

.outer_j:
    cmp     r9d, esi
    jge     .next_i
    mov     r10d, r9d
    inc     r10d                    ; k = j + 1

.outer_k:
    cmp     r10d, esi
    jge     .next_j
    mov     ecx, dword [rdi + r8*4]
    cmp     ecx, dword [rdi + r9*4]
    jne     .next_k
    cmp     ecx, dword [rdi + r10*4]
    jne     .next_k

    mov     ecx, r10d
    sub     ecx, r8d
    add     ecx, ecx                ; distance = 2 * (k - i)
    cmp     ecx, eax
    jge     .next_k
    mov     eax, ecx

.next_k:
    inc     r10d
    jmp     .outer_k

.next_j:
    inc     r9d
    jmp     .outer_j

.next_i:
    inc     r8d
    jmp     .outer_i

.finish:
    cmp     eax, 0x7fffffff
    jne     .done
    mov     eax, -1

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
