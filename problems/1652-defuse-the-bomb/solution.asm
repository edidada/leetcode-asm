; LeetCode 1652. Defuse the Bomb
; int *decrypt(int *code, int codeSize, int k, int *returnSize)
; k > 0 时累加后 k 个元素，k < 0 时累加前 |k| 个元素，k = 0 时结果全为 0。
;
; System V AMD64 ABI: rdi = code, esi = codeSize, edx = k, rcx = returnSize

default rel

section .bss
align 4
decrypt_result:
    resd 1000

section .text
global decrypt
decrypt:
    push    rbx
    lea     r8, [rel decrypt_result]
    mov     dword [rcx], esi
    test    esi, esi
    jle     .done
    test    edx, edx
    jz      .zero_all

    xor     r9d, r9d                ; i
.outer:
    cmp     r9d, esi
    jge     .done
    xor     eax, eax                ; sum
    test    edx, edx
    js      .negative

    mov     r10d, 1                 ; j
.positive:
    cmp     r10d, edx
    jg      .store
    mov     r11d, r9d
    add     r11d, r10d
    cmp     r11d, esi
    jl      .pos_ok
    sub     r11d, esi
.pos_ok:
    add     eax, dword [rdi + r11*4]
    inc     r10d
    jmp     .positive

.negative:
    mov     r10d, edx
    neg     r10d                    ; |k|
    mov     r11d, 1                 ; j = 1..|k|
.neg_loop:
    cmp     r11d, r10d
    jg      .store
    mov     ebx, r9d
    sub     ebx, r11d
    jns     .neg_ok
    add     ebx, esi
.neg_ok:
    add     eax, dword [rdi + rbx*4]
    inc     r11d
    jmp     .neg_loop

.store:
    mov     dword [r8 + r9*4], eax
    inc     r9d
    jmp     .outer

.zero_all:
    xor     r9d, r9d
.zloop:
    cmp     r9d, esi
    jge     .done
    mov     dword [r8 + r9*4], 0
    inc     r9d
    jmp     .zloop

.done:
    mov     rax, r8
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
