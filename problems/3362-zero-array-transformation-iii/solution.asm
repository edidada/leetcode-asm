; LeetCode 3362. Zero Array Transformation III
; int maxRemoval(int* nums, int numsSize, int** queries, int queriesSize, int* queriesColSize)
;
default rel

section .bss
align 4
ql3:    resd 100005
qr3:    resd 100005
qn3:    resd 100005
qs3:    resd 100005
qo3:    resd 100005
qh3:    resd 100005
qd3:    resd 100005

section .text
global maxRemoval
maxRemoval:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 96
    mov     [rsp], rdi
    mov     r12d, esi
    mov     [rsp+8], rdx
    mov     [rsp+16], ecx
    lea     rax, [rel qr3]
    mov     [rsp+24], rax
    lea     rax, [rel qo3]
    mov     [rsp+32], rax
    lea     rax, [rel qd3]
    mov     [rsp+40], rax
    lea     rbx, [rel ql3]
    lea     rbp, [rel qr3]
    xor     r8d, r8d
.cp:
    cmp     r8d, [rsp+16]
    jge     .cpd
    mov     rax, [rsp+8]
    movsxd  rdx, r8d
    mov     rax, [rax + rdx*8]
    mov     edx, [rax]
    mov     ecx, [rax + 4]
    movsxd  rax, r8d
    mov     [rbx + rax*4], edx
    mov     [rbp + rax*4], ecx
    inc     r8d
    jmp     .cp
.cpd:
    lea     rdi, [rel qn3]
    mov     ecx, r12d
    inc     ecx
    xor     eax, eax
    rep stosd
    xor     r8d, r8d
.cnt:
    cmp     r8d, [rsp+16]
    jge     .cntd
    movsxd  rax, r8d
    movsxd  rdx, dword [rbx + rax*4]
    lea     rsi, [rel qn3]
    inc     dword [rsi + rdx*4]
    inc     r8d
    jmp     .cnt
.cntd:
    lea     rsi, [rel qn3]
    lea     rdi, [rel qs3]
    xor     ecx, ecx
    xor     eax, eax
.pf:
    cmp     ecx, r12d
    jg      .pfd
    movsxd  rdx, ecx
    mov     [rdi + rdx*4], eax
    mov     edx, [rsi + rdx*4]
    add     eax, edx
    inc     ecx
    jmp     .pf
.pfd:
    lea     r10, [rel qo3]
    xor     r8d, r8d
.fl:
    cmp     r8d, [rsp+16]
    jge     .fld
    movsxd  rax, r8d
    movsxd  rdx, dword [rbx + rax*4]
    mov     eax, [rdi + rdx*4]
    movsxd  rcx, eax
    inc     dword [rdi + rdx*4]
    mov     [r10 + rcx*4], r8d
    inc     r8d
    jmp     .fl
.fld:
    lea     rdi, [rel qd3]
    mov     ecx, r12d
    add     ecx, 2
    xor     eax, eax
    rep stosd
    lea     rdi, [rel qs3]
    lea     rbp, [rel qh3]
    xor     r9d, r9d
    xor     r13d, r13d
    xor     r14d, r14d
    xor     r15d, r15d
.lp:
    cmp     r15d, r12d
    jge     .lpd
    movsxd  rax, r15d
    mov     ecx, [rdi + rax*4]
    mov     edx, [rsi + rax*4]
    sub     ecx, edx
.pi:
    movsxd  rax, r15d
    cmp     ecx, [rdi + rax*4]
    jge     .pid
    movsxd  r8, ecx
    mov     r8d, [r10 + r8*4]
    movsxd  r8, r8d
    mov     r11, [rsp+24]
    mov     edx, [r11 + r8*4]
    movsxd  r8, r9d
    mov     [rbp + r8*4], edx
    inc     r9d
    mov     r8d, r9d
    dec     r8d
.su:
    test    r8d, r8d
    jle     .sud
    mov     r10d, r8d
    dec     r10d
    shr     r10d, 1
    movsxd  r11, r8d
    mov     eax, [rbp + r11*4]
    movsxd  r11, r10d
    cmp     eax, [rbp + r11*4]
    jle     .sud
    mov     edx, [rbp + r11*4]
    mov     [rbp + r11*4], eax
    movsxd  r11, r8d
    mov     [rbp + r11*4], edx
    mov     r8d, r10d
    jmp     .su
.sud:
    lea     r10, [rel qo3]
    inc     ecx
    jmp     .pi
.pid:
    movsxd  rax, r15d
    mov     rdx, [rsp+40]
    mov     eax, [rdx + rax*4]
    add     r14d, eax
.wl:
    mov     rdx, [rsp]
    movsxd  rax, r15d
    mov     eax, [rdx + rax*4]
    cmp     r14d, eax
    jge     .wn
    test    r9d, r9d
    jz      .bad
    mov     eax, [rbp]
    dec     r9d
    test    r9d, r9d
    jle     .pod
    movsxd  r8, r9d
    mov     edx, [rbp + r8*4]
    mov     [rbp], edx
    xor     ecx, ecx
.sd:
    lea     r8d, [rcx + rcx + 1]
    cmp     r8d, r9d
    jge     .pod
    mov     r10d, r8d
    inc     r10d
    cmp     r10d, r9d
    jge     .noc
    movsxd  r11, r8d
    mov     edx, [rbp + r11*4]
    movsxd  r11, r10d
    cmp     edx, [rbp + r11*4]
    jge     .noc
    mov     r8d, r10d
.noc:
    mov     r11, rcx
    mov     edx, [rbp + r11*4]
    movsxd  r11, r8d
    mov     r10d, [rbp + r11*4]
    cmp     r10d, edx
    jle     .pod
    mov     r11, rcx
    mov     [rbp + r11*4], r10d
    movsxd  r11, r8d
    mov     [rbp + r11*4], edx
    mov     ecx, r8d
    jmp     .sd
.pod:
    cmp     eax, r15d
    jl      .bad
    inc     r14d
    inc     r13d
    movsxd  rdx, eax
    inc     rdx
    mov     r11, [rsp+40]
    dec     dword [r11 + rdx*4]
    jmp     .wl
.wn:
    inc     r15d
    jmp     .lp
.lpd:
    mov     eax, [rsp+16]
    sub     eax, r13d
    jmp     .fin
.bad:
    mov     eax, -1
.fin:
    add     rsp, 96
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
