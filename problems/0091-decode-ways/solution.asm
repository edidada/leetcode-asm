; LeetCode 91. Decode Ways
; int numDecodings(char *s)
; 两变量滚动 DP。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global numDecodings
numDecodings:
    movzx   eax, byte [rdi]
    test    eax, eax
    jz      .zero
    mov     r8d, 1
    xor     r9d, r9d
    cmp     eax, 48
    je      .start
    mov     r9d, 1
.start:
    mov     ecx, 1
.loop:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .done
    xor     r10d, r10d
    cmp     eax, 48
    je      .no_single
    add     r10d, r9d
.no_single:
    mov     edx, ecx
    dec     edx
    movzx   r11d, byte [rdi + rdx]
    cmp     r11d, 49
    je      .pair
    cmp     r11d, 50
    jne     .after_pair
    cmp     eax, 54
    jg      .after_pair
.pair:
    add     r10d, r8d
.after_pair:
    mov     r8d, r9d
    mov     r9d, r10d
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r9d
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
