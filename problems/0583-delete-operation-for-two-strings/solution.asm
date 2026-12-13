; LeetCode 583. Delete Operation for Two Strings
; int minDistance583(char *word1, char *word2)
; 求最长公共子序列长度 L，答案为 n + m - 2L（滚动两行 DP）。
;
; System V AMD64 ABI: rdi = word1, rsi = word2, 返回值 eax

default rel

section .text
global minDistance583
minDistance583:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    xor     r14d, r14d
.len1:
    cmp     byte [r12 + r14], 0
    je      .len1d
    inc     r14d
    jmp     .len1
.len1d:
    xor     r15d, r15d
.len2:
    cmp     byte [r13 + r15], 0
    je      .len2d
    inc     r15d
    jmp     .len2
.len2d:
    lea     r8, [rel prev583]
    lea     r9, [rel cur583]
    xor     ecx, ecx
.zero:
    cmp     ecx, r15d
    jg      .zerod
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero
.zerod:
    xor     ebx, ebx
.row:
    cmp     ebx, r14d
    jge     .done
    mov     dword [r9], 0
    mov     ebp, 1
.col:
    cmp     ebp, r15d
    jg      .cold
    movsxd  rax, ebx
    movzx   ecx, byte [r12 + rax - 1]
    movsxd  rax, ebp
    movzx   edx, byte [r13 + rax - 1]
    cmp     ecx, edx
    jne     .diff
    movsxd  rax, ebp
    mov     ecx, [r8 + rax*4 - 4]
    inc     ecx
    jmp     .store
.diff:
    movsxd  rax, ebp
    mov     ecx, [r8 + rax*4]
    mov     edx, [r9 + rax*4 - 4]
    cmp     edx, ecx
    jle     .store
    mov     ecx, edx
.store:
    movsxd  rax, ebp
    mov     [r9 + rax*4], ecx
    inc     ebp
    jmp     .col
.cold:
    mov     rax, r8
    mov     r8, r9
    mov     r9, rax
    inc     ebx
    jmp     .row
.done:
    movsxd  rax, r15d
    mov     eax, [r8 + rax*4]
    mov     ecx, r14d
    add     ecx, r15d
    sub     ecx, eax
    sub     ecx, eax
    mov     eax, ecx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
prev583: resd 1005
cur583:  resd 1005

section .note.GNU-stack noalloc noexec nowrite progbits
