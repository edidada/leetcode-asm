; 903. Valid Permutations for DI Sequence
; int numPermsDISequence(char *s)
; dp[j] 表示长度 i、末位排名 j 的合法排列数，用前缀/后缀和 O(n^2) 转移。
default rel
section .bss
align 32
dp903: resd 302
nx903: resd 302
section .text
global numPermsDISequence
numPermsDISequence:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    lea     rbx, [rel dp903]
    lea     rbp, [rel nx903]
    mov     dword [rbx], 1
    xor     r13d, r13d
    mov     r14d, 1000000007
.lp:
    movzx   eax, byte [r12 + r13]
    test    al, al
    jz      .d
    xor     r9d, r9d
    xor     ecx, ecx
    cmp     al, 73
    jne     .down
.up:
    mov     [rbp + rcx*4], r9d
    add     r9d, [rbx + rcx*4]
    cmp     r9d, r14d
    jb      .upn
    sub     r9d, r14d
.upn:
    inc     ecx
    cmp     ecx, r13d
    jle     .up
    mov     [rbp + rcx*4], r9d
    jmp     .sw
.down:
    xor     r9d, r9d
    mov     ecx, r13d
.dl:
    add     r9d, [rbx + rcx*4]
    cmp     r9d, r14d
    jb      .dln
    sub     r9d, r14d
.dln:
    mov     [rbp + rcx*4], r9d
    dec     ecx
    jns     .dl
.sw:
    mov     rax, rbx
    mov     rbx, rbp
    mov     rbp, rax
    inc     r13d
    jmp     .lp
.d:
    xor     r9d, r9d
    xor     ecx, ecx
.sm:
    cmp     ecx, r13d
    jg      .smd
    add     r9d, [rbx + rcx*4]
    cmp     r9d, r14d
    jb      .smn
    sub     r9d, r14d
.smn:
    inc     ecx
    jmp     .sm
.smd:
    mov     eax, r9d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits