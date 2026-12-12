; LeetCode 1255. Maximum Score Words Formed by Letters
; int maxScoreWords(char** words, int wordsSize, char* letters, int lettersSize,
;                   int* score, int scoreSize)
;
; wordsSize <= 14，直接枚举全部子集：对每个子集现场统计字母用量与得分，
; 与 letters 的字母表比较，取可行子集的最大得分。

section .text
global maxScoreWords
maxScoreWords:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 256

    mov     rbx, rdi                  ; words
    mov     r12d, esi                 ; wordsSize
    mov     r14, rdx                  ; letters
    mov     r15d, ecx                 ; lettersSize
    mov     r13, r8                   ; score

    lea     rdi, [rsp]                ; avail[26]
    mov     ecx, 26
    xor     eax, eax
    rep stosd

    xor     ecx, ecx
.cnt:
    cmp     ecx, r15d
    jge     .go
    movzx   eax, byte [r14 + rcx]
    sub     eax, 97
    inc     dword [rsp + rax*4]
    inc     ecx
    jmp     .cnt

.go:
    mov     eax, 1
    mov     ecx, r12d
    shl     eax, cl
    mov     [rsp+224], eax            ; 子集上限
    xor     r8d, r8d                  ; best
    xor     r9d, r9d                  ; mask
.ml:
    cmp     r9d, [rsp+224]
    jge     .fin
    lea     rdi, [rsp+112]            ; tmp[26]
    mov     ecx, 26
    xor     eax, eax
    rep stosd
    xor     r10d, r10d                ; 子集得分
    xor     r11d, r11d                ; i
.wl:
    cmp     r11d, r12d
    jge     .chk
    bt      r9d, r11d
    jnc     .wn
    mov     rsi, [rbx + r11*8]
    xor     ecx, ecx
.ch:
    movzx   eax, byte [rsi + rcx]
    test    eax, eax
    jz      .wn
    sub     eax, 97
    inc     dword [rsp+112 + rax*4]
    add     r10d, [r13 + rax*4]
    inc     ecx
    jmp     .ch
.wn:
    inc     r11d
    jmp     .wl
.chk:
    xor     ecx, ecx
.cm:
    cmp     ecx, 26
    jge     .ok
    mov     eax, [rsp+112 + rcx*4]
    cmp     eax, [rsp + rcx*4]
    jg      .next
    inc     ecx
    jmp     .cm
.ok:
    cmp     r10d, r8d
    jle     .next
    mov     r8d, r10d
.next:
    inc     r9d
    jmp     .ml
.fin:
    mov     eax, r8d
    add     rsp, 256
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits