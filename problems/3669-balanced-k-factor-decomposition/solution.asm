; LeetCode 3669. Balanced K-Factor Decomposition
; int* minDifference(int n, int k, int* returnSize)
;
default rel

section .bss
align 4
dv7:    resd 130
dn7:    resd 4
kk7:    resd 4
cs7:    resd 8
bs7:    resd 8
bd7:    resd 4

section .text
global minDifference
minDifference:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32
    mov     r12d, edi
    mov     [rel kk7], esi
    mov     [rsp], rdx
    lea     rbx, [rel dv7]
    xor     r13d, r13d
    mov     ecx, 1
.dl:
    cmp     ecx, r12d
    jg      .dld
    mov     eax, r12d
    xor     edx, edx
    div     ecx
    test    edx, edx
    jnz     .dn
    movsxd  rdx, r13d
    mov     [rbx + rdx*4], ecx
    inc     r13d
.dn:
    inc     ecx
    jmp     .dl
.dld:
    mov     [rel dn7], r13d
    mov     dword [rel bd7], 0x7fffffff
    mov     edi, r12d
    xor     esi, esi
    xor     edx, edx
    mov     ecx, 0x7fffffff
    xor     r8d, r8d
    call    kdfs
    mov     rdx, [rsp]
    mov     eax, [rel kk7]
    mov     [rdx], eax
    lea     rax, [rel bs7]
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---- 内部递归：edi=剩余积 esi=已选个数 edx=起始约数下标 ecx=当前最小 r8d=当前最大 ----
kdfs:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi
    mov     r13d, esi
    mov     r14d, edx
    mov     r15d, ecx
    mov     ebx, r8d
    mov     eax, [rel kk7]
    dec     eax
    cmp     r13d, eax
    jl      .more
    lea     rax, [rel dv7]
    movsxd  rdx, r14d
    cmp     r12d, [rax + rdx*4]
    jl      .done
    lea     rax, [rel cs7]
    movsxd  rdx, r13d
    mov     [rax + rdx*4], r12d
    mov     eax, r12d
    cmp     eax, r15d
    jge     .n1
    mov     r15d, eax
.n1:
    cmp     eax, ebx
    jle     .n2
    mov     ebx, eax
.n2:
    mov     edx, ebx
    sub     edx, r15d
    cmp     edx, [rel bd7]
    jge     .done
    mov     [rel bd7], edx
    lea     rsi, [rel cs7]
    lea     rdi, [rel bs7]
    xor     ecx, ecx
.cp:
    cmp     ecx, [rel kk7]
    jge     .done
    mov     eax, [rsi + rcx*4]
    mov     [rdi + rcx*4], eax
    inc     ecx
    jmp     .cp
.more:
    mov     ebp, r14d
.jl:
    cmp     ebp, [rel dn7]
    jge     .done
    lea     rax, [rel dv7]
    movsxd  rdx, ebp
    mov     esi, [rax + rdx*4]
    mov     eax, r12d
    xor     edx, edx
    div     esi
    test    edx, edx
    jnz     .jn
    lea     r9, [rel cs7]
    movsxd  rdx, r13d
    mov     [r9 + rdx*4], esi
    mov     ecx, r15d
    cmp     esi, ecx
    jge     .m1
    mov     ecx, esi
.m1:
    mov     r8d, ebx
    cmp     esi, r8d
    jle     .m2
    mov     r8d, esi
.m2:
    mov     edi, eax
    mov     esi, r13d
    inc     esi
    mov     edx, ebp
    call    kdfs
.jn:
    inc     ebp
    jmp     .jl
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
