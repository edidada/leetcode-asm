; LeetCode 1012. Numbers With Repeated Digits
; int numDupDigitsAtMostN(int n)
;
; 用总数减去「各位数字互不相同」的个数。按长度分段统计，再对同长度逐位枚举。

section .bss
align 4
dig:  resd 12
used: resb 12

section .text
global numDupDigitsAtMostN
numDupDigitsAtMostN:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     ebx, edi
    cmp     ebx, 0
    jg      .go
    xor     eax, eax
    jmp     .out
.go:
    mov     eax, ebx
    xor     ecx, ecx
    mov     r8d, 10
.cvt:
    test    eax, eax
    jz      .cvtd
    xor     edx, edx
    div     r8d
    lea     rsi, [rel dig]
    movsxd  r9, ecx
    mov     [rsi + r9*4], edx
    inc     ecx
    jmp     .cvt
.cvtd:
    mov     r12d, ecx
    xor     r9d, r9d
    mov     r10d, r12d
    dec     r10d
.rev:
    cmp     r9d, r10d
    jge     .revd
    lea     rsi, [rel dig]
    movsxd  r8, r9d
    mov     eax, [rsi + r8*4]
    movsxd  r8, r10d
    mov     edx, [rsi + r8*4]
    movsxd  r8, r9d
    mov     [rsi + r8*4], edx
    movsxd  r8, r10d
    mov     [rsi + r8*4], eax
    inc     r9d
    dec     r10d
    jmp     .rev
.revd:
    xor     r13d, r13d
    mov     r14d, 1
.sl:
    cmp     r14d, r12d
    jge     .sld
    mov     edi, 9
    mov     esi, r14d
    dec     esi
    call    perm
    imul    eax, 9
    add     r13d, eax
    inc     r14d
    jmp     .sl
.sld:
    lea     rdi, [rel used]
    xor     eax, eax
    mov     ecx, 12
    rep stosb
    xor     r15d, r15d
.dl:
    cmp     r15d, r12d
    jge     .dld
    lea     rsi, [rel dig]
    movsxd  rax, r15d
    mov     ebp, [rsi + rax*4]
    xor     r8d, r8d
    test    r15d, r15d
    jnz     .st
    mov     r8d, 1
.st:
.dd:
    cmp     r8d, ebp
    jge     .ddd
    lea     rcx, [rel used]
    movsxd  rax, r8d
    cmp     byte [rcx + rax], 0
    jne     .dn2
    mov     edi, 10
    sub     edi, r15d
    dec     edi
    mov     esi, r12d
    sub     esi, r15d
    dec     esi
    call    perm
    add     r13d, eax
.dn2:
    inc     r8d
    jmp     .dd
.ddd:
    lea     rcx, [rel used]
    movsxd  rax, ebp
    cmp     byte [rcx + rax], 0
    jne     .dld
    mov     byte [rcx + rax], 1
    inc     r15d
    jmp     .dl
.dld:
    cmp     r15d, r12d
    jne     .fin
    inc     r13d
.fin:
    mov     eax, ebx
    sub     eax, r13d
.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; perm(edi=a, esi=b) -> eax = a*(a-1)*...*(a-b+1)
perm:
    mov     eax, 1
    test    esi, esi
    jle     .d
.pl:
    imul    eax, edi
    dec     edi
    dec     esi
    jnz     .pl
.d:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits