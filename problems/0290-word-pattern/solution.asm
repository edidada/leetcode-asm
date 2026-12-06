; LeetCode 290. Word Pattern
; bool wordPattern(char *pattern, char *s)
; 按空格切分单词，维护 pattern 字符到单词序号的映射与单词到字符的反向映射，双向都必须一致。
;
; System V AMD64 ABI

default rel

section .bss
align 2
wp_c2w:
    resw 256
wp_w2c:
    resb 4096

section .text
global wordPattern
wordPattern:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12, rsi
    lea     r13, [rel wp_c2w]
    lea     r14, [rel wp_w2c]
    mov     rdi, r13
    mov     ecx, 512
    xor     eax, eax
    rep     stosb
    mov     rdi, r14
    mov     ecx, 4096
    rep     stosb
    xor     r15d, r15d
    xor     r8d, r8d
.loop:
    movzx   eax, byte [rbx + r8]
    test    al, al
    jz      .pat_end
.skip:
    movzx   edx, byte [r12]
    cmp     dl, 32
    jne     .word_check
    inc     r12
    jmp     .skip
.word_check:
    test    dl, dl
    jz      .bad
    movzx   ecx, word [r13 + rax * 2]
    test    ecx, ecx
    jnz     .have_map
    mov     edx, r15d
    inc     edx
    mov     word [r13 + rax * 2], dx
    movzx   ecx, byte [r14 + r15]
    test    ecx, ecx
    jnz     .word_used
    mov     byte [r14 + r15], al
    jmp     .advance
.word_used:
    cmp     ecx, eax
    jne     .bad
    jmp     .advance
.have_map:
    dec     ecx
    cmp     ecx, r15d
    jne     .bad
.advance:
    movzx   edx, byte [r12]
    test    dl, dl
    jz      .adv_done
    cmp     dl, 32
    je      .adv_done
    inc     r12
    jmp     .advance
.adv_done:
    inc     r15d
    inc     r8d
    jmp     .loop
.pat_end:
.tail:
    movzx   edx, byte [r12]
    cmp     dl, 32
    jne     .tail_check
    inc     r12
    jmp     .tail
.tail_check:
    test    dl, dl
    jnz     .bad
    mov     eax, 1
    jmp     .out
.bad:
    xor     eax, eax
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
