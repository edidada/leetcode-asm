; LeetCode 1720. Decode XORed Array
; int *decode(int *encoded, int encodedSize, int first, int *returnSize)
; result[0] = first，result[i+1] = result[i] ^ encoded[i]。
;
; System V AMD64 ABI: rdi = encoded, esi = encodedSize,
;                     edx = first, rcx = returnSize

default rel

section .bss
align 4
decode_buffer:
    resd 10001

section .text
global decode
decode:
    lea     r8, [rel decode_buffer]
    mov     eax, esi
    inc     eax
    mov     dword [rcx], eax        ; *returnSize = encodedSize + 1
    mov     dword [r8], edx         ; result[0] = first
    xor     r9d, r9d                ; i = 0

.loop:
    cmp     r9d, esi
    jge     .done
    mov     eax, dword [r8 + r9*4]
    xor     eax, dword [rdi + r9*4]
    mov     dword [r8 + r9*4 + 4], eax
    inc     r9d
    jmp     .loop

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
