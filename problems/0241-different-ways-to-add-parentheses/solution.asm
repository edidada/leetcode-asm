; 241. Different Ways to Add Parentheses
default rel
extern malloc
section .text

; rec241(e=rdi, lo=esi, hi=edx, cnt=rcx) -> int*
rec241:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56

    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    mov     r15, rcx

    mov     edi, 16384
    call    malloc wrt ..plt
    mov     rbx, rax
    xor     ebp, ebp
    mov     [rsp + 0], r13d
.loop:
    mov     eax, [rsp + 0]
    cmp     eax, r14d
    jg      .endloop
    cdqe
    movzx   ecx, byte [r12 + rax]
    cmp     cl, '+'
    je      .op
    cmp     cl, '-'
    je      .op
    cmp     cl, '*'
    je      .op
    inc     dword [rsp + 0]
    jmp     .loop
.op:
    mov     [rsp + 40], rcx
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, [rsp + 0]
    dec     edx
    lea     rcx, [rsp + 8]
    call    rec241
    mov     [rsp + 24], rax
    mov     rdi, r12
    mov     esi, [rsp + 0]
    inc     esi
    mov     edx, r14d
    lea     rcx, [rsp + 16]
    call    rec241
    mov     [rsp + 32], rax
    xor     r8d, r8d
.la:
    cmp     r8d, [rsp + 8]
    jge     .lan
    mov     r10, [rsp + 24]
    movsxd  rax, r8d
    mov     eax, [r10 + rax*4]
    xor     r9d, r9d
.lb:
    cmp     r9d, [rsp + 16]
    jge     .lbn
    mov     r11, [rsp + 32]
    movsxd  rdx, r9d
    mov     edi, [r11 + rdx*4]
    mov     edx, eax
    mov     rsi, [rsp + 40]
    cmp     sil, '+'
    je      .addv
    cmp     sil, '-'
    je      .subv
    imul    edx, edi
    jmp     .st
.addv:
    add     edx, edi
    jmp     .st
.subv:
    sub     edx, edi
.st:
    movsxd  rsi, ebp
    mov     [rbx + rsi*4], edx
    inc     ebp
    inc     r9d
    jmp     .lb
.lbn:
    inc     r8d
    jmp     .la
.lan:
    inc     dword [rsp + 0]
    jmp     .loop
.endloop:
    test    ebp, ebp
    jnz     .store
    xor     eax, eax
    mov     ecx, r13d
.pn:
    cmp     ecx, r14d
    jg      .pnd
    imul    eax, eax, 10
    movsxd  rdx, ecx
    movzx   edx, byte [r12 + rdx]
    sub     edx, 48
    add     eax, edx
    inc     ecx
    jmp     .pn
.pnd:
    mov     [rbx], eax
    mov     ebp, 1
.store:
    mov     [r15], ebp
    mov     rax, rbx
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

global diffWaysToCompute
diffWaysToCompute:
    push    rbx
    push    r12
    sub     rsp, 24
    mov     r12, rdi
    mov     rbx, rsi
    xor     edx, edx
.len:
    cmp     byte [r12 + rdx], 0
    je      .lend
    inc     edx
    jmp     .len
.lend:
    dec     edx
    mov     rdi, r12
    xor     esi, esi
    mov     rcx, rsp
    call    rec241
    mov     ecx, [rsp]
    mov     [rbx], ecx
    add     rsp, 24
    pop     r12
    pop     rbx
    ret