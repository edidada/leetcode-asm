; LeetCode 1304. Find N Unique Integers Sum up to Zero
; int *sumZero(int n, int *returnSize)
; 依次放入 1, -1, 2, -2, ...；若 n 为奇数，最后再补一个 0。
;
; System V AMD64 ABI: edi = n, rsi = returnSize

default rel

section .bss
align 4
sum_zero_buffer:
    resd 1000

section .text
global sumZero
sumZero:
    lea     r8, [rel sum_zero_buffer]
    mov     dword [rsi], edi        ; returnSize = n

    mov     ecx, edi
    shr     ecx, 1                  ; 对数
    xor     eax, eax                ; 输出下标
    xor     edx, edx                ; k
.loop:
    cmp     edx, ecx
    jge     .odd
    mov     r9d, edx
    inc     r9d
    mov     dword [r8 + rax*4], r9d
    neg     r9d
    mov     dword [r8 + rax*4 + 4], r9d
    add     eax, 2
    inc     edx
    jmp     .loop

.odd:
    test    edi, 1
    jz      .done
    mov     dword [r8 + rax*4], 0

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
