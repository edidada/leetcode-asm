; LeetCode 3461. Check if Digits Are Equal in String After Operations I
; bool hasSameDigits(char *s)
; 反复把相邻数字替换为 (a + b) % 10，直到只剩两位，判断它们是否相等。
;
; System V AMD64 ABI: rdi = s, 返回值 al

default rel

section .bss
digit_work:
    resb 128

section .text
global hasSameDigits
hasSameDigits:
    lea     r8, [rel digit_work]
    xor     ecx, ecx
.copy:
    mov     al, byte [rdi + rcx]
    mov     byte [r8 + rcx], al
    test    al, al
    je      .copied
    inc     ecx
    jmp     .copy

.copied:
    ; ecx = 当前串长度
.compress:
    cmp     ecx, 2
    jle     .check
    xor     edx, edx                ; 写入位置
.compress_loop:
    lea     eax, [rdx + 1]
    cmp     eax, ecx
    jge     .compressed
    movzx   eax, byte [r8 + rdx]
    sub     eax, '0'
    movzx   r9d, byte [r8 + rdx + 1]
    sub     r9d, '0'
    add     eax, r9d
    cmp     eax, 10
    jl      .store
    sub     eax, 10                 ; (a + b) % 10
.store:
    add     eax, '0'
    mov     byte [r8 + rdx], al
    inc     edx
    jmp     .compress_loop
.compressed:
    dec     ecx
    jmp     .compress

.check:
    movzx   eax, byte [r8]
    movzx   edx, byte [r8 + 1]
    cmp     eax, edx
    sete    al
    movzx   eax, al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
