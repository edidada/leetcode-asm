; LeetCode 990. Satisfiability of Equality Equations
; bool equationsPossible(char** equations, int equationsSize)
;
; 并查集：先合并所有 == 的字母，再检查每个 != 是否落在同一集合。

section .bss
align 4
par: resb 26

section .text
global equationsPossible
equationsPossible:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    lea     rdi, [rel par]
    xor     ecx, ecx
.init:
    cmp     ecx, 26
    jge     .initd
    mov     [rdi + rcx], cl
    inc     ecx
    jmp     .init
.initd:
    xor     r13d, r13d
.p1:
    cmp     r13d, r12d
    jge     .p1d
    movsxd  rax, r13d
    mov     r14, [rbx + rax*8]
    cmp     byte [r14 + 1], 61
    jne     .p1n
    movzx   edi, byte [r14]
    sub     edi, 97
    movzx   esi, byte [r14 + 3]
    sub     esi, 97
    call    unite
.p1n:
    inc     r13d
    jmp     .p1
.p1d:
    xor     r13d, r13d
.p2:
    cmp     r13d, r12d
    jge     .p2d
    movsxd  rax, r13d
    mov     r14, [rbx + rax*8]
    cmp     byte [r14 + 1], 33
    jne     .p2n
    movzx   edi, byte [r14]
    sub     edi, 97
    call    root
    mov     r15d, eax
    movzx   edi, byte [r14 + 3]
    sub     edi, 97
    call    root
    cmp     eax, r15d
    jne     .p2n
    xor     eax, eax
    jmp     .out
.p2n:
    inc     r13d
    jmp     .p2
.p2d:
    mov     eax, 1
.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; unite(edi, esi)
unite:
    push    rbx
    push    rbp
    sub     rsp, 8
    mov     ebp, esi
    call    root
    mov     ebx, eax
    mov     edi, ebp
    call    root
    lea     rcx, [rel par]
    movsxd  rdx, ebx
    mov     [rcx + rdx], al
    add     rsp, 8
    pop     rbp
    pop     rbx
    ret

; root(edi) -> eax
root:
    lea     rcx, [rel par]
    movsxd  rax, edi
    movzx   eax, byte [rcx + rax]
.rl:
    movsxd  rdx, eax
    movzx   r8d, byte [rcx + rdx]
    cmp     r8d, eax
    je      .rd
    mov     eax, r8d
    jmp     .rl
.rd:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits