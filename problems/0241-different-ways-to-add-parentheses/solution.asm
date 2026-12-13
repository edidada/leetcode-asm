; 241. Different Ways to Add Parentheses -- 分治 + bump 分配器
default rel
section .text

; rec(e=rdi, lo=esi, hi=edx, cnt=rcx) -> int*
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
    mov     edx, [rel idx241]
    movsxd  r8, edx
    lea     r9, [rel pool241]
    mov     [r9 + r8*4], eax
    inc     edx
    mov     [rel idx241], edx
    mov     dword [r15], 1
    lea     rax, [r9 + r8*4]
    jmp     .ret

.split:
    mov     eax, [rel idx241]
    mov     [rsp + 0], eax
    mov     dword [rsp + 48], 0
    mov     [rsp + 40], r13d
.outer:
    mov     eax, [rsp + 40]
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
    mov     edx, [rsp + 40]
    dec     edx
    lea     rcx, [rsp + 16]
    call    rec241
    mov     [rsp + 8], rax
    mov     rdi, r12
    mov     esi, [rsp + 40]
    inc     esi
    mov     edx, r14d
    lea     rcx, [rsp + 24]
    call    rec241
    mov     [rsp + 32], rax

    xor     r8d, r8d
.la:
    cmp     r8d, [rsp + 16]
    jge     .onx
    xor     r9d, r9d
.lb:
    cmp     r9d, [rsp + 24]
    jge     .lbn
    mov     r10, [rsp + 8]
    movsxd  rax, r8d
    mov     eax, [r10 + rax*4]
    mov     r11, [rsp + 32]
    movsxd  rdx, r9d
    mov     edx, [r11 + rdx*4]
    mov     rsi, [rsp + 56]
    cmp     sil, '+'
    je      .addv
    cmp     sil, '-'
    je      .subv
    imul    eax, edx
    jmp     .store
.addv:
    add     eax, edx
    jmp     .store
.subv:
    sub     eax, edx
.store:
    mov     ecx, [rel idx241]
    movsxd  rdi, ecx
    lea     r11, [rel pool241]
    mov     [r11 + rdi*4], eax
    inc     ecx
    mov     [rel idx241], ecx
    inc     dword [rsp + 48]
    inc     r9d
    jmp     .lb
.lbn:
    inc     r8d
    jmp     .la
.onx:
    inc     dword [rsp + 40]
    jmp     .outer
.outerd:
    mov     eax, [rsp + 48]
    mov     [r15], eax
    mov     eax, [rsp + 0]
    movsxd  rax, eax
    lea     r9, [rel pool241]
    lea     rax, [r9 + rax*4]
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
    mov     dword [rel idx241], 0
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

section .bss
align 4
idx241: resd 1
pool241: resd 200000