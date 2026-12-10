; LeetCode 1312. Minimum Insertion Steps to Make a String Palindrome
; int minInsertions(char* s)
;
; 最少插入次数 = n - 最长回文子序列长度。区间 DP，按长度递增填表。

section .bss
align 16
dp12: resd 250000

section .text
global minInsertions
minInsertions:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    xor     r12d, r12d
.cnt:
    cmp     byte [rbx + r12], 0
    je      .go
    inc     r12d
    jmp     .cnt
.go:
    cmp     r12d, 1
    jle     .triv
    lea     r13, [rel dp12]

    xor     ecx, ecx
.base:
    cmp     ecx, r12d
    jge     .len2
    mov     eax, ecx
    imul    eax, r12d
    add     eax, ecx
    movsxd  rax, eax
    mov     dword [r13 + rax*4], 1
    inc     ecx
    jmp     .base

.len2:
    mov     r14d, 2                   ; 长度
.lp:
    cmp     r14d, r12d
    jg      .fin
    xor     r15d, r15d                ; i
.il:
    mov     eax, r15d
    add     eax, r14d
    dec     eax
    cmp     eax, r12d
    jge     .lenx
    mov     r8d, eax                  ; j
    movzx   r9d, byte [rbx + r15]
    movzx   r10d, byte [rbx + r8]
    cmp     r9d, r10d
    jne     .diff
    ; dp[i][j] = dp[i+1][j-1] + 2
    mov     eax, r15d
    inc     eax
    imul    eax, r12d
    add     eax, r8d
    dec     eax
    movsxd  rax, eax
    mov     r11d, [r13 + rax*4]
    add     r11d, 2
    jmp     .st
.diff:
    mov     eax, r15d
    inc     eax
    imul    eax, r12d
    add     eax, r8d
    movsxd  rax, eax
    mov     r11d, [r13 + rax*4]       ; dp[i+1][j]
    mov     eax, r15d
    imul    eax, r12d
    add     eax, r8d
    dec     eax
    movsxd  rax, eax
    mov     r9d, [r13 + rax*4]        ; dp[i][j-1]
    cmp     r9d, r11d
    jle     .st
    mov     r11d, r9d
.st:
    mov     eax, r15d
    imul    eax, r12d
    add     eax, r8d
    movsxd  rax, eax
    mov     [r13 + rax*4], r11d
    inc     r15d
    jmp     .il
.lenx:
    inc     r14d
    jmp     .lp
.fin:
    mov     eax, r12d
    dec     eax
    mov     r8d, eax
    xor     eax, eax
    imul    eax, r12d
    add     eax, r8d
    movsxd  rax, eax
    mov     eax, [r13 + rax*4]
    mov     r8d, r12d
    sub     r8d, eax
    mov     eax, r8d
    jmp     .out
.triv:
    xor     eax, eax
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits