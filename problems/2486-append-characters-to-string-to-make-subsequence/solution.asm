; LeetCode 2486. Append Characters to String to Make Subsequence
; int appendCharacters(char *s, char *t)
; 双指针：尽量在 s 中按顺序匹配 t 的前缀，未能匹配的 t 后缀长度即为答案。
;
; System V AMD64 ABI: rdi = s, rsi = t, 返回值 eax

default rel

section .text
global appendCharacters
appendCharacters:
    xor     eax, eax                ; i, 指向 s
    xor     ecx, ecx                ; j, 指向 t
.loop:
    movzx   edx, byte [rdi + rax]
    test    dl, dl
    jz      .count
    movzx   r8d, byte [rsi + rcx]
    test    r8b, r8b
    jz      .count
    cmp     dl, r8b
    jne     .advance
    inc     ecx
.advance:
    inc     eax
    jmp     .loop

.count:
    mov     r9d, ecx
.len:
    cmp     byte [rsi + r9], 0
    je      .ret
    inc     r9d
    jmp     .len
.ret:
    mov     eax, r9d
    sub     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
