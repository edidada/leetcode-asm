; LeetCode 1673. Find the Most Competitive Subsequence
; int *mostCompetitive(int *nums, int numsSize, int k, int *returnSize)
; 单调栈：当栈顶元素大于当前元素，且弹出后仍有足够元素凑满 k 个时弹出。
; 最终取栈中前 k 个元素。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k,
;                     rcx = returnSize

default rel

section .bss
align 4
competitive_buf:
    resd 100000

section .text
global mostCompetitive
mostCompetitive:
    lea     r8, [rel competitive_buf]
    mov     r10d, edx               ; k
    mov     r11, rcx                ; returnSize
    xor     r9d, r9d                ; 栈大小
    xor     ecx, ecx                ; i

.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]

.while:
    test    r9d, r9d
    je      .push
    mov     eax, dword [r8 + r9*4 - 4]
    cmp     eax, edx
    jle     .push

    ; 弹出后还能否凑满 k 个： (top-1) + (n-i) >= k
    mov     eax, esi
    sub     eax, ecx
    add     eax, r9d
    dec     eax
    cmp     eax, r10d
    jl      .push
    dec     r9d
    jmp     .while

.push:
    mov     dword [r8 + r9*4], edx
    inc     r9d
    inc     ecx
    jmp     .loop

.done:
    mov     dword [r11], r10d
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
