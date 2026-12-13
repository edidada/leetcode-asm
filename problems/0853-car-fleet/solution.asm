; 853. Car Fleet
; int carFleet(int target, int *pos, int n, int *speed, int n2)
; 按位置降序，用时间比较（交叉相乘避免浮点）判断是否与前车合并成同一车队。
default rel
section .bss
pp853: resd 1100
ss853: resd 1100
section .text
global carFleet
carFleet:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12d, edi
    mov     r13, rsi
    mov     r14d, edx
    mov     r15, rcx
    lea     rbx, [rel pp853]
    lea     rbp, [rel ss853]
    xor     ecx, ecx
.cp:
    cmp     ecx, r14d
    jge     .srt
    movsxd  rax, ecx
    mov     edx, [r13 + rax*4]
    mov     r8d, [r15 + rax*4]
    mov     r9d, ecx
.ci:
    test    r9d, r9d
    jz      .cpl
    movsxd  r10, r9d
    dec     r10
    mov     eax, [rbx + r10*4]
    cmp     eax, edx
    jge     .cpl
    mov     [rbx + r10*4 + 4], eax
    mov     eax, [rbp + r10*4]
    mov     [rbp + r10*4 + 4], eax
    dec     r9d
    jmp     .ci
.cpl:
    movsxd  r10, r9d
    mov     [rbx + r10*4], edx
    mov     [rbp + r10*4], r8d
    inc     ecx
    jmp     .cp
.srt:
    test    r14d, r14d
    jnz     .go
    xor     eax, eax
    jmp     .ret
.go:
    mov     r8d, 1
    xor     r9d, r9d
    mov     r10d, 1
.lp:
    cmp     r10d, r14d
    jge     .fin
    movsxd  rax, r10d
    mov     ecx, r12d
    sub     ecx, [rbx + rax*4]
    movsxd  rdx, r9d
    movsxd  rdi, ecx
    mov     ecx, [rbp + rdx*4]
    imul    rdi, rcx
    movsxd  rax, r9d
    mov     ecx, r12d
    sub     ecx, [rbx + rax*4]
    movsxd  rax, r10d
    mov     esi, [rbp + rax*4]
    movsxd  rcx, ecx
    imul    rcx, rsi
    cmp     rdi, rcx
    jle     .nx
    inc     r8d
    mov     r9d, r10d
.nx:
    inc     r10d
    jmp     .lp
.fin:
    mov     eax, r8d
.ret:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits