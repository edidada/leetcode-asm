; LeetCode 3467. Transform Array by Parity
; int *transformArray(int *nums, int numsSize, int *returnSize)
; 先写入所有偶数，再写入所有奇数，结果放在静态缓冲区。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 4
transform_array_result:
    resd 512

section .text
global transformArray
transformArray:
    lea     r8, [rel transform_array_result]
    mov     dword [rdx], esi        ; *returnSize = numsSize
    xor     ecx, ecx                ; i = 0
    xor     r9d, r9d                ; out = 0

.even_loop:
    cmp     ecx, esi
    jge     .odd_start
    mov     eax, dword [rdi + rcx*4]
    test    eax, 1
    jnz     .even_next
    mov     dword [r8 + r9*4], eax
    inc     r9d
.even_next:
    inc     ecx
    jmp     .even_loop

.odd_start:
    xor     ecx, ecx

.odd_loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx*4]
    test    eax, 1
    jz      .odd_next
    mov     dword [r8 + r9*4], eax
    inc     r9d
.odd_next:
    inc     ecx
    jmp     .odd_loop

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
