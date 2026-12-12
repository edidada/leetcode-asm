; LeetCode 1416. Restore The Array
; int numberOfArrays(char* s, int k)
;
; dp[i] = 前 i 个字符的拆分方案数。从 i 往后扩展数字，超过 k 就停。

section .bss
align 16
dp16: resd 100005

section .text
global numberOfArrays
numberOfArrays:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi
    xor     r13d, r13d
.sl:
    cmp     byte [rbx + r13], 0
    je      .sld
    inc     r13d
    jmp     .sl
.sld:
    lea     rdi, [rel dp16]
    mov     ecx, 100005
    xor     eax, eax
    rep stosd
    mov     dword [rel dp16], 1

    lea     r8, [rel dp16]
    mov     r14, 1000000007
    xor     ecx, ecx
.ol:
    cmp     ecx, r13d
    jge     .fin
    movsxd  rax, ecx
    cmp     byte [rbx + rax], '0'
    je      .nx
    movsxd  r9, dword [r8 + rcx*4]
    test    r9, r9
    jz      .nx
    xor     r10, r10
    mov     r11d, ecx
.il:
    cmp     r11d, r13d
    jge     .nx
    movsxd  rax, r11d
    movzx   eax, byte [rbx + rax]
    sub     eax, '0'
    imul    r10, r10, 10
    add     r10, rax
    cmp     r10, r12
    jg      .nx
    lea     eax, [r11 + 1]
    movsxd  rax, eax
    movsxd  rdx, dword [r8 + rax*4]
    add     rdx, r9
    cmp     rdx, r14
    jl      .st
    sub     rdx, r14
.st:
    mov     [r8 + rax*4], edx
    inc     r11d
    jmp     .il
.nx:
    inc     ecx
    jmp     .ol
.fin:
    movsxd  rax, r13d
    mov     eax, [r8 + rax*4]
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
