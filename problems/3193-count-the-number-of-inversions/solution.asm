; LeetCode 3193. Count the Number of Inversions
; int numberOfPermutations(int n, int** requirements, int requirementsSize, int* requirementsColSize)
;
default rel

section .bss
align 4
rq:     resd 305
pr1:    resd 405
pr2:    resd 405

section .text
global numberOfPermutations
numberOfPermutations:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32
    mov     r12d, edi
    mov     [rsp], rsi
    mov     [rsp+8], edx
    lea     rbx, [rel rq]
    xor     ecx, ecx
.rqi:
    cmp     ecx, r12d
    jge     .rqid
    mov     dword [rbx + rcx*4], -1
    inc     ecx
    jmp     .rqi
.rqid:
    xor     r14d, r14d
    xor     ecx, ecx
.rl:
    cmp     ecx, [rsp+8]
    jge     .rd
    mov     rax, [rsp]
    movsxd  rdx, ecx
    mov     rax, [rax + rdx*8]
    mov     edx, [rax]
    mov     r8d, [rax + 4]
    movsxd  rdx, edx
    mov     [rbx + rdx*4], r8d
    cmp     r8d, r14d
    jle     .rn
    mov     r14d, r8d
.rn:
    inc     ecx
    jmp     .rl
.rd:
    lea     rbp, [rel pr1]
    lea     r15, [rel pr2]
    xor     ecx, ecx
.zi:
    cmp     ecx, r14d
    jg      .zid
    mov     dword [rbp + rcx*4], 0
    inc     ecx
    jmp     .zi
.zid:
    mov     dword [rbp], 1
    mov     r8d, 2
.il:
    cmp     r8d, r12d
    jg      .id
    xor     ecx, ecx
.zi2:
    cmp     ecx, r14d
    jg      .zi2d
    mov     dword [r15 + rcx*4], 0
    inc     ecx
    jmp     .zi2
.zi2d:
    xor     r9, r9
    xor     ecx, ecx
.jl:
    cmp     ecx, r14d
    jg      .jd
    movsxd  rax, ecx
    movsxd  rdx, dword [rbp + rax*4]
    add     r9, rdx
    mov     eax, ecx
    sub     eax, r8d
    test    eax, eax
    js      .jn
    cdqe
    movsxd  rdx, dword [rbp + rax*4]
    sub     r9, rdx
.jn:
    mov     rax, r9
    mov     rdi, 1000000007
    cqo
    idiv    rdi
    mov     r9, rdx
    test    r9, r9
    jge     .jok
    add     r9, rdi
.jok:
    movsxd  rax, ecx
    mov     [r15 + rax*4], r9d
    inc     ecx
    jmp     .jl
.jd:
    lea     eax, [r8d - 1]
    cdqe
    mov     eax, [rbx + rax*4]
    cmp     eax, 0
    jl      .sw
    mov     r10d, eax
    xor     ecx, ecx
.kl:
    cmp     ecx, r14d
    jg      .kd
    cmp     ecx, r10d
    je      .kn
    mov     dword [r15 + rcx*4], 0
.kn:
    inc     ecx
    jmp     .kl
.kd:
.sw:
    mov     rax, rbp
    mov     rbp, r15
    mov     r15, rax
    inc     r8d
    jmp     .il
.id:
    mov     eax, r12d
    dec     eax
    cdqe
    movsxd  rax, dword [rbx + rax*4]
    mov     eax, [rbp + rax*4]
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
