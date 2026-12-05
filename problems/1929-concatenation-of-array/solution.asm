; LeetCode 1929. Concatenation of Array
; int *getConcatenation(int *nums, int numsSize, int *returnSize)
; result[i] = result[i + n] = nums[i]。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 4
concat_buffer:
    resd 2000

section .text
global getConcatenation
getConcatenation:
    lea     r8, [rel concat_buffer]
    mov     eax, esi
    add     eax, eax
    mov     dword [rdx], eax        ; returnSize = 2 * n
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .done
    mov     r9d, dword [rdi + rcx*4]
    mov     dword [r8 + rcx*4], r9d
    lea     r10d, [rsi + rcx]
    mov     dword [r8 + r10*4], r9d
    inc     ecx
    jmp     .loop

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
