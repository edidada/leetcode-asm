; LeetCode 796. Rotate String
; bool rotateString(char *s, char *goal)
; 长度必须相同，枚举位移并用环形下标逐字符比较。
;
; System V AMD64 ABI

default rel

section .text
global rotateString
rotateString:
    xor     eax, eax
.l1:
    cmp     byte [rdi + rax], 0
    je      .l1_done
    inc     eax
    jmp     .l1
.l1_done:
    mov     r8d, eax
    xor     eax, eax
.l2:
    cmp     byte [rsi + rax], 0
    je      .l2_done
    inc     eax
    jmp     .l2
.l2_done:
    cmp     eax, r8d
    jne     .no
    test    r8d, r8d
    jz      .yes
    xor     r9d, r9d
.outer:
    cmp     r9d, r8d
    jge     .no
    xor     r10d, r10d
.inner:
    cmp     r10d, r8d
    jge     .yes
    mov     r11d, r9d
    add     r11d, r10d
    cmp     r11d, r8d
    jl      .idx_ok
    sub     r11d, r8d
.idx_ok:
    mov     al, byte [rdi + r11]
    cmp     al, byte [rsi + r10]
    jne     .next_shift
    inc     r10d
    jmp     .inner
.next_shift:
    inc     r9d
    jmp     .outer
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
