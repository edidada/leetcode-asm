; 241. Different Ways to Add Parentheses -- 分治，每个结点 malloc 自己的结果数组
default rel
extern malloc
extern realloc
extern free
section .text

; rec241(e=rdi, lo=esi, hi=edx, cnt=rcx) -> int*
rec241:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 72

    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    mov     r15, rcx

    mov     ebx, r13d
    xor     ebp, ebp
.scan:
    cmp     ebx, r14d
    jg      .scand
    movsxd  rax, ebx
    movzx   eax, byte [r12 + rax]
    cmp     al, '+'
    je      .has
    cmp     al, '-'
    je      .has
    cmp     al, '*'
    jne     .sn
.has:
    mov     ebp, 1
    jmp     .scand
.sn:
    inc     ebx
    jmp     .scan
.scand:
    test    ebp, ebp
    jnz     .split

    xor     eax, eax
    mov     ebx, r13d
.pnum:
    cmp     ebx, r14d
    jg      .pnumd
    imul    eax, eax, 10
    movsxd  rdx, ebx
    movzx   edx, byte [r12 + rdx]
    sub     edx, 48
    add     eax, edx
    inc     ebx
    jmp     .pnum
.pnumd:
    mov     [rsp + 64], eax
    mov     edi, 4
    call    malloc wrt ..plt
    mov     edx, [rsp + 64]
    mov     [rax], edx
    mov     dword [r15], 1
    jmp     .ret

.split:
    mov     qword [rsp + 0], 0
    mov     dword [rsp + 48], 0
    mov     [rsp + 8], r13d
    xor     ebx, ebx
.outer:
    mov     eax, [rsp + 8]
    cmp     eax, r14d
    jg      .outerd
    cdqe
    movzx   ecx, byte [r12 + rax]
    cmp     cl, '+'
    je      .op
    cmp     cl, '-'
    je      .op
    cmp     cl, '*'
    jne     .onx
.op:
    mov     [rsp + 56], rcx
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, [rsp + 8]
    dec     edx
    lea     rcx, [rsp + 16]
    call    rec241
    mov     [rsp + 32], rax
    mov     rdi, r12
    mov     esi, [rsp + 8]
    inc     esi
    mov     edx, r14d
    lea     rcx, [rsp + 24]
    call    rec241
    mov     [rsp + 40], rax

    mov     eax, [rsp + 16]
    imul    eax, [rsp + 24]
    add     eax, [rsp + 48]
    movsxd  rsi, eax
    cmp     rsi, [rsp + 0]
    jle     .havecap
    lea     edx, [rax*2 + 8]
    mov     [rsp + 0], rdx
    mov     rdi, rbx
    movsxd  rsi, edx
    shl     rsi, 2
    call    realloc wrt ..plt
    mov     rbx, rax
.havecap:
    xor     r8d, r8d
.la:
    cmp     r8d, [rsp + 16]
    jge     .lan
    mov     r10, [rsp + 32]
    movsxd  rax, r8d
    mov     eax, [r10 + rax*4]
    xor     r9d, r9d
.lb:
    cmp     r9d, [rsp + 24]
    jge     .lbn
    mov     r11, [rsp + 40]
    movsxd  rdx, r9d
    mov     edx, [r11 + rdx*4]
    mov     rsi, [rsp + 56]
    cmp     sil, '+'
    je      .addv
    cmp     sil, '-'
    je      .subv
    imul    eax, edx
    jmp     .st
.addv:
    add     eax, edx
    jmp     .st
.subv:
    sub     eax, edx
.st:
    mov     ecx, [rsp + 48]
    movsxd  rdi, ecx
    mov     [rbx + rdi*4], eax
    inc     ecx
    mov     [rsp + 48], ecx
    inc     r9d
    jmp     .lb
.lbn:
    inc     r8d
    jmp     .la
.lan:
    mov     rdi, [rsp + 32]
    call    free wrt ..plt
    mov     rdi, [rsp + 40]
    call    free wrt ..plt
.onx:
    inc     dword [rsp + 8]
    jmp     .outer
.outerd:
    mov     eax, [rsp + 48]
    mov     [r15], eax
    mov     rax, rbx
.ret:
    add     rsp, 72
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