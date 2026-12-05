; LeetCode 844. Backspace String Compare
; bool backspaceCompare(char *s, char *t)
; 分别用栈处理退格，再比较处理后的字符串。
;
; System V AMD64 ABI: rdi = s, rsi = t, 返回值 al

default rel

section .bss
backspace_s:
    resb 256
backspace_t:
    resb 256

section .text
global backspaceCompare
backspaceCompare:
    lea     r8, [rel backspace_s]
    xor     ecx, ecx
.loop_s:
    mov     al, byte [rdi]
    test    al, al
    jz      .done_s
    cmp     al, '#'
    jne     .push_s
    test    ecx, ecx
    jz      .next_s
    dec     ecx
    jmp     .next_s
.push_s:
    mov     byte [r8 + rcx], al
    inc     ecx
.next_s:
    inc     rdi
    jmp     .loop_s
.done_s:
    mov     byte [r8 + rcx], 0

    lea     r8, [rel backspace_t]
    xor     ecx, ecx
.loop_t:
    mov     al, byte [rsi]
    test    al, al
    jz      .done_t
    cmp     al, '#'
    jne     .push_t
    test    ecx, ecx
    jz      .next_t
    dec     ecx
    jmp     .next_t
.push_t:
    mov     byte [r8 + rcx], al
    inc     ecx
.next_t:
    inc     rsi
    jmp     .loop_t
.done_t:
    mov     byte [r8 + rcx], 0

    lea     r8, [rel backspace_s]
    lea     r9, [rel backspace_t]
.compare:
    mov     al, byte [r8]
    cmp     al, byte [r9]
    jne     .false
    test    al, al
    jz      .true
    inc     r8
    inc     r9
    jmp     .compare

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
