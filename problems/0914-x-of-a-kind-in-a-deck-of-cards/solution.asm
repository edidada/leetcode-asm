; LeetCode 914. X of a Kind in a Deck of Cards
; bool hasGroupsSizeX(int* deck, int deckSize)
;
; 统计每个点数出现次数，求所有次数的 gcd，gcd >= 2 才可行。

%define MAXV 1000

section .bss
align 4
cnt: resd MAXV

section .text
global hasGroupsSizeX
hasGroupsSizeX:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi

    lea     rdi, [rel cnt]
    xor     eax, eax
    xor     ecx, ecx
.clr:
    cmp     ecx, MAXV
    jge     .clrd
    mov     dword [rdi + rcx*4], 0
    inc     ecx
    jmp     .clr
.clrd:
    xor     ecx, ecx
.cnt:
    cmp     ecx, r12d
    jge     .cntd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    movsxd  rdx, edx
    lea     rdi, [rel cnt]
    inc     dword [rdi + rdx*4]
    inc     ecx
    jmp     .cnt
.cntd:
    xor     r13d, r13d         ; gcd
    lea     rdi, [rel cnt]
    xor     ecx, ecx
.gcdl:
    cmp     ecx, MAXV
    jge     .gcdd
    movsxd  rax, ecx
    mov     r8d, [rdi + rax*4]
    test    r8d, r8d
    jz      .gn
    mov     eax, r13d
    mov     r9d, r8d
.gg:
    test    r9d, r9d
    jz      .ggd
    xor     edx, edx
    div     r9d
    mov     eax, r9d
    mov     r9d, edx
    jmp     .gg
.ggd:
    mov     r13d, eax
.gn:
    inc     ecx
    jmp     .gcdl
.gcdd:
    xor     eax, eax
    cmp     r13d, 2
    jl      .out
    mov     eax, 1
.out:
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits