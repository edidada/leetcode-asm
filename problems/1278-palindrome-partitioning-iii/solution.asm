; LeetCode 1278. Palindrome Partitioning III
; int palindromePartition(char* s, int k)
;
; cost[i][j] = 把 s[i..j] 变成回文的最少改动数；
; dp[m][i] = 把前 i 个字符切成 m 段回文的最小总改动。

section .bss
align 16
cost78: resd 10201
dp78:   resd 10201

section .text
global palindromePartition
palindromePartition:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi                 ; k
    xor     r13d, r13d
.len:
    cmp     byte [rbx + r13], 0
    je      .go
    inc     r13d
    jmp     .len
.go:
    lea     r14, [rel cost78]
    ; 长度 1
    xor     ecx, ecx
.c1:
    cmp     ecx, r13d
    jge     .c2
    mov     eax, ecx
    imul    eax, r13d
    add     eax, ecx
    movsxd  rax, eax
    mov     dword [r14 + rax*4], 0
    inc     ecx
    jmp     .c1
.c2:
    mov     r8d, 2
.cl:
    cmp     r8d, r13d
    jg      .dp
    xor     ecx, ecx
.ci:
    mov     eax, ecx
    add     eax, r8d
    dec     eax                       ; j = i + len - 1
    cmp     eax, r13d
    jge     .cn
    mov     r9d, eax                  ; j
    movzx   eax, byte [rbx + rcx]
    movzx   edx, byte [rbx + r9]
    xor     r15d, r15d
    cmp     eax, edx
    je      .same
    mov     r15d, 1
.same:
    ; cost[i][j] = cost[i+1][j-1] + (s[i]!=s[j])
    cmp     r8d, 2                    ; 长度 2 时内层为空串
    je      .st
    mov     eax, ecx
    inc     eax
    imul    eax, r13d
    add     eax, r9d
    dec     eax
    movsxd  rax, eax
    add     r15d, [r14 + rax*4]
.st:
    mov     eax, ecx
    imul    eax, r13d
    add     eax, r9d
    movsxd  rax, eax
    mov     [r14 + rax*4], r15d
    inc     ecx
    jmp     .ci
.cn:
    inc     r8d
    jmp     .cl

.dp:
    lea     r15, [rel dp78]
    ; dp[1][i] = cost[0][i-1]
    mov     ecx, 1
.b1:
    cmp     ecx, r13d
    jg      .m2
    mov     eax, r13d
    add     eax, ecx                  ; 1*N + i
    movsxd  rax, eax
    mov     edx, ecx
    dec     edx
    movsxd  rdx, edx
    mov     r8d, [r14 + rdx*4]        ; cost[0][i-1]
    mov     [r15 + rax*4], r8d
    inc     ecx
    jmp     .b1
.m2:
    mov     r8d, 2                    ; m
.ml:
    cmp     r8d, r12d
    jg      .fin
    mov     r9d, r8d                  ; i 从 m 开始
.mi:
    cmp     r9d, r13d
    jg      .mn
    mov     r10d, 0x7ffffff0          ; best
    mov     ecx, r8d
    dec     ecx                       ; j 从 m-1
.mj:
    cmp     ecx, r9d
    jge     .mje
    ; dp[m-1][j]
    mov     eax, r8d
    dec     eax
    imul    eax, r13d
    add     eax, ecx
    movsxd  rax, eax
    mov     edx, [r15 + rax*4]
    ; cost[j][i-1]
    mov     eax, ecx
    imul    eax, r13d
    add     eax, r9d
    dec     eax
    movsxd  rax, eax
    add     edx, [r14 + rax*4]
    cmp     edx, r10d
    jge     .mjn
    mov     r10d, edx
.mjn:
    inc     ecx
    jmp     .mj
.mje:
    mov     eax, r8d
    imul    eax, r13d
    add     eax, r9d
    movsxd  rax, eax
    mov     [r15 + rax*4], r10d
    inc     r9d
    jmp     .mi
.mn:
    inc     r8d
    jmp     .ml
.fin:
    mov     eax, r12d
    imul    eax, r13d
    add     eax, r13d
    movsxd  rax, eax
    mov     eax, [r15 + rax*4]
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits