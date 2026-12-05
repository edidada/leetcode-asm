; LeetCode 3602. Hexadecimal and Hexatrigesimal Conversion
; char *concatHex36(int n)
; 先把 n^2 转成十六进制，再把 n^3 转成三十六进制，拼接到静态缓冲区。
;
; System V AMD64 ABI: edi = n

default rel

section .bss
align 1
hex36_buffer:
    resb 64

section .text
global concatHex36
concatHex36:
    mov     r9d, edi                ; n
    lea     r8, [rel hex36_buffer]

    ; ---- n^2 in base 16 ----
    mov     eax, r9d
    imul    eax, eax
    mov     ecx, 16
    xor     r10d, r10d              ; digit count
.gen1:
    xor     edx, edx
    div     ecx
    cmp     edx, 10
    jl      .g1_num
    add     edx, 'A' - 10
    jmp     .g1_put
.g1_num:
    add     edx, '0'
.g1_put:
    mov     byte [r8], dl
    inc     r8
    inc     r10d
    test    eax, eax
    jnz     .gen1

    mov     r11, r8
    sub     r11, r10
    lea     rsi, [r8 - 1]
    mov     rdi, r11
.rev1:
    cmp     rdi, rsi
    jae     .rev1_done
    mov     al, byte [rdi]
    mov     dl, byte [rsi]
    mov     byte [rdi], dl
    mov     byte [rsi], al
    inc     rdi
    dec     rsi
    jmp     .rev1
.rev1_done:

    ; ---- n^3 in base 36 ----
    mov     eax, r9d
    imul    eax, r9d
    imul    eax, r9d
    mov     ecx, 36
    xor     r10d, r10d
.gen2:
    xor     edx, edx
    div     ecx
    cmp     edx, 10
    jl      .g2_num
    add     edx, 'A' - 10
    jmp     .g2_put
.g2_num:
    add     edx, '0'
.g2_put:
    mov     byte [r8], dl
    inc     r8
    inc     r10d
    test    eax, eax
    jnz     .gen2

    mov     r11, r8
    sub     r11, r10
    lea     rsi, [r8 - 1]
    mov     rdi, r11
.rev2:
    cmp     rdi, rsi
    jae     .rev2_done
    mov     al, byte [rdi]
    mov     dl, byte [rsi]
    mov     byte [rdi], dl
    mov     byte [rsi], al
    inc     rdi
    dec     rsi
    jmp     .rev2
.rev2_done:

    mov     byte [r8], 0
    lea     rax, [rel hex36_buffer]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
