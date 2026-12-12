; LeetCode 12. Integer to Roman
; char *intToRoman(int num)
;
; 13 个「数值-符号」对按降序贪心：能减就减，并把对应符号（1 或 2 个字符）
; 追加进静态缓冲区。Max 3999 -> 15 个字符，缓冲区 32 字节足够。
;
; System V AMD64 ABI: rdi = num

default rel

section .rodata
ro_vals: dd 1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1
ro_syms: db 'M', 0, 'C', 'M', 'D', 0, 'C', 'D', 'C', 0, 'X', 'C'
         db 'L', 0, 'X', 'L', 'X', 0, 'I', 'X', 'V', 0, 'I', 'V', 'I', 0
ro_len:  db 1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1

section .bss
ro_buf: resb 32

section .text

global intToRoman
intToRoman:
    push    rbx

    lea     r8, [rel ro_buf]
    xor     ecx, ecx                ; 输出下标
    mov     eax, edi                ; num
    lea     r11, [rel ro_vals]
    lea     rsi, [rel ro_syms]
    lea     rdi, [rel ro_len]
    xor     r9d, r9d                ; 表下标
.outer:
    cmp     r9d, 13
    jge     .done
    mov     r10d, dword [r11 + r9*4]
.inner:
    cmp     eax, r10d
    jl      .next
    sub     eax, r10d
    lea     rbx, [rsi + r9*2]
    mov     dl, byte [rbx]
    mov     byte [r8 + rcx], dl
    inc     ecx
    cmp     byte [rdi + r9], 1
    je      .inner
    mov     dl, byte [rbx + 1]
    mov     byte [r8 + rcx], dl
    inc     ecx
    jmp     .inner
.next:
    inc     r9d
    jmp     .outer
.done:
    mov     byte [r8 + rcx], 0
    mov     rax, r8
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
