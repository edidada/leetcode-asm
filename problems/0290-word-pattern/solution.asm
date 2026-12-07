; LeetCode 290. Word Pattern
; bool wordPattern(char *pattern, char *s)
; 为每个 pattern 字符分配一个单词槽位，槽位记录单词起始指针与长度；重复的 pattern 字符要求单词完全相同，
; 同一个单词也不允许对应两个不同的 pattern 字符。
;
; System V AMD64 ABI

default rel

section .bss
align 8
wp_pat_slot:
    resd 256
wp_sl_ptr:
    resq 64
wp_sl_len:
    resd 64
wp_sl_char:
    resb 64

section .text
global wordPattern
wordPattern:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12, rsi
    lea     rdi, [rel wp_pat_slot]
    xor     eax, eax
    mov     ecx, 64
    rep     stosq
    lea     r9, [rel wp_pat_slot]
    lea     r10, [rel wp_sl_ptr]
    lea     r11, [rel wp_sl_len]
    lea     rdi, [rel wp_sl_char]
    xor     r13d, r13d
    xor     ebp, ebp
.pat_loop:
    mov     al, byte [rbx + rbp]
    test    al, al
    jz      .pat_end
.pat_skip:
    mov     dl, byte [r12]
    cmp     dl, 32
    jne     .word_start
    inc     r12
    jmp     .pat_skip
.word_start:
    test    dl, dl
    jz      .bad
    mov     r15, r12
    xor     r14d, r14d
.word_scan:
    mov     dl, byte [r12]
    test    dl, dl
    jz      .word_end
    cmp     dl, 32
    je      .word_end
    inc     r12
    inc     r14d
    jmp     .word_scan
.word_end:
    movzx   esi, al
    mov     ecx, dword [r9 + rsi * 4]
    test    ecx, ecx
    jz      .new_word
    dec     ecx
    cmp     dword [r11 + rcx * 4], r14d
    jne     .bad
    mov     rdx, qword [r10 + rcx * 8]
    xor     r8d, r8d
.word_cmp:
    cmp     r8d, r14d
    jge     .advance
    mov     al, byte [rdx + r8]
    cmp     al, byte [r15 + r8]
    jne     .bad
    inc     r8d
    jmp     .word_cmp
.new_word:
    xor     r8d, r8d
.search:
    cmp     r8d, r13d
    jge     .create
    cmp     dword [r11 + r8 * 4], r14d
    jne     .search_next
    mov     rdx, qword [r10 + r8 * 8]
    xor     ecx, ecx
.slot_cmp:
    cmp     ecx, r14d
    jge     .reuse
    mov     al, byte [rdx + rcx]
    cmp     al, byte [r15 + rcx]
    jne     .search_next
    inc     ecx
    jmp     .slot_cmp
.reuse:
    movzx   eax, byte [rdi + r8]
    cmp     eax, esi
    jne     .bad
    mov     eax, r8d
    inc     eax
    mov     dword [r9 + rsi * 4], eax
    jmp     .advance
.search_next:
    inc     r8d
    jmp     .search
.create:
    mov     qword [r10 + r13 * 8], r15
    mov     dword [r11 + r13 * 4], r14d
    mov     byte [rdi + r13], sil
    mov     eax, r13d
    inc     eax
    mov     dword [r9 + rsi * 4], eax
    inc     r13d
    jmp     .advance
.advance:
    inc     ebp
    jmp     .pat_loop
.pat_end:
    mov     al, byte [r12]
    cmp     al, 32
    jne     .tail_check
    inc     r12
    jmp     .pat_end
.tail_check:
    test    al, al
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
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
