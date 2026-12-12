; LeetCode 132. Palindrome Partitioning II
; int minCut(char *s)
;
; 先 O(n^2) 求出所有回文子串表，再一维 DP：dp[j] = min(dp[i-1]+1)。

default rel

section .bss
align 8
pal132: resb 2001 * 2001
dp132:  resd 2048

section .text

global minCut
minCut:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14

    xor     ecx, ecx
.sl:
    cmp     byte [rdi + rcx], 0
    je      .sld
    inc     ecx
    jmp     .sl
.sld:
    mov     r13d, ecx
    test    r13d, r13d
    jz      .zero
    mov     r12, rdi
    lea     r14, [pal132]

    mov     eax, r13d
    imul    eax, r13d
    xor     ecx, ecx
.clr:
    cmp     ecx, eax
    jge     .clrd
    mov     byte [r14 + rcx], 0
    inc     ecx
    jmp     .clr
.clrd:

    xor     ebx, ebx
.pi:
    cmp     ebx, r13d
    jge     .pid
    mov     eax, ebx
    imul    eax, r13d
    add     eax, ebx
    mov     byte [r14 + rax], 1

    lea     edx, [ebx + 1]
    cmp     edx, r13d
    jge     .pin
    movzx   ecx, byte [r12 + rbx]
    movzx   edx, byte [r12 + rbx + 1]
    cmp     ecx, edx
    jne     .pin
    mov     eax, ebx
    imul    eax, r13d
    add     eax, ebx
    inc     eax
    mov     byte [r14 + rax], 1
.pin:
    inc     ebx
    jmp     .pi
.pid:
    mov     ebp, 2
.pl:
    cmp     ebp, r13d
    jge     .pld
    xor     ebx, ebx
.pli:
    mov     eax, ebx
    add     eax, ebp
    cmp     eax, r13d
    jge     .pln
    movzx   ecx, byte [r12 + rbx]
    mov     edx, eax
    movzx   r8d, byte [r12 + rdx]
    cmp     ecx, r8d
    jne     .plin
    lea     ecx, [ebx + 1]
    imul    ecx, r13d
    add     ecx, eax
    dec     ecx
    cmp     byte [r14 + rcx], 0
    je      .plin
    mov     ecx, ebx
    imul    ecx, r13d
    add     ecx, eax
    mov     byte [r14 + rcx], 1
.plin:
    inc     ebx
    jmp     .pli
.pln:
    inc     ebp
    jmp     .pl
.pld:
    lea     r8, [dp132]
    mov     dword [r8], 0
    mov     ebx, 1
.dj:
    cmp     ebx, r13d
    jge     .djd
    mov     [r8 + rbx*4], ebx
    xor     ebp, ebp
.di:
    cmp     ebp, ebx
    jg      .djn
    mov     eax, ebp
    imul    eax, r13d
    add     eax, ebx
    cmp     byte [r14 + rax], 0
    je      .din
    xor     edx, edx
    test    ebp, ebp
    jz      .dcand
    mov     edx, [r8 + rbp*4 - 4]
    inc     edx
.dcand:
    cmp     edx, [r8 + rbx*4]
    jge     .din
    mov     [r8 + rbx*4], edx
.din:
    inc     ebp
    jmp     .di
.djn:
    inc     ebx
    jmp     .dj
.djd:
    mov     eax, [r8 + rbx*4 - 4]
    jmp     .ret
.zero:
    xor     eax, eax
.ret:
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits