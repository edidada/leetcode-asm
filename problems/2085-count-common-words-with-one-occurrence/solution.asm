; LeetCode 2085. Count Common Words With One Occurrence
; int countWords(char **words1, int words1Size, char **words2, int words2Size)
; 对 words1 中的每个单词，分别统计它在两个数组里出现的次数；
; 当两个次数都恰好为 1 时计入答案。
;
; System V AMD64 ABI: rdi = words1, esi = words1Size,
;                     rdx = words2, ecx = words2Size, 返回值 eax

default rel

section .text
global countWords
countWords:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; words1
    mov     r13d, esi               ; words1Size
    mov     r14, rdx                ; words2
    mov     r15d, ecx               ; words2Size
    xor     ebx, ebx                ; 答案
    xor     r8d, r8d                ; i

.outer:
    cmp     r8d, r13d
    jge     .done
    xor     r9d, r9d                ; 在 words1 中的出现次数
    xor     r10d, r10d
.c1:
    cmp     r10d, r13d
    jge     .c1_done
    mov     rdi, [r12 + r10*8]
    mov     rsi, [r12 + r8*8]
    call    .str_eq
    add     r9d, eax
    inc     r10d
    jmp     .c1
.c1_done:
    cmp     r9d, 1
    jne     .next
    xor     r9d, r9d                ; 在 words2 中的出现次数
    xor     r10d, r10d
.c2:
    cmp     r10d, r15d
    jge     .c2_done
    mov     rdi, [r14 + r10*8]
    mov     rsi, [r12 + r8*8]
    call    .str_eq
    add     r9d, eax
    inc     r10d
    jmp     .c2
.c2_done:
    cmp     r9d, 1
    jne     .next
    inc     ebx
.next:
    inc     r8d
    jmp     .outer

.done:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; 字符串相等返回 1，否则 0；rdi = a, rsi = b
.str_eq:
.loop:
    mov     al, byte [rdi]
    mov     dl, byte [rsi]
    cmp     al, dl
    jne     .no
    test    al, al
    jz      .eq
    inc     rdi
    inc     rsi
    jmp     .loop
.no:
    xor     eax, eax
    ret
.eq:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
