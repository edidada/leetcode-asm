; 368. Largest Divisible Subset
default rel
extern qsort
extern malloc
section .text

cmp368:
    mov     eax, [rdi]
    sub     eax, [rsi]
    ret

global largestDivisibleSubset
largestDivisibleSubset:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    mov     dword [r14], 0
    test    r13d, r13d
    jz      .null

    mov     rdi, r12
    movsxd  rsi, r13d
    mov     edx, 4
    lea     rcx, [rel cmp368]
    call    qsort wrt ..plt

    lea     r15, [rel dp368]
    lea     rbx, [rel pre368]
    xor     ecx, ecx
.init:
    cmp     ecx, r13d
    jge     .initd
    movsxd  rax, ecx
    mov     dword [r15 + rax*4], 1
    mov     dword [rbx + rax*4], -1
    inc     ecx
    jmp     .init
.initd:
    mov     ecx, 1
.outer:
    cmp     ecx, r13d
    jge     .outerd
    movsxd  rax, ecx
    mov     r8d, [r12 + rax*4]
    xor     r11d, r11d
.inner:
    cmp     r11d, ecx
    jge     .innerd
    movsxd  r9, r11d
    mov     r10d, [r12 + r9*4]
    mov     eax, r8d
    xor     edx, edx
    div     r10d
    test    edx, edx
    jnz     .nextj
    movsxd  rax, r11d
    mov     edx, [r15 + rax*4]
    inc     edx
    movsxd  rax, ecx
    cmp     edx, [r15 + rax*4]
    jle     .nextj
    mov     [r15 + rax*4], edx
    movsxd  rax, r11d
    mov     [rbx + rcx*4], eax
.nextj:
    inc     r11d
    jmp     .inner
.innerd:
    inc     ecx
    jmp     .outer
.outerd:
    mov     edx, [r15]
    xor     r8d, r8d
    mov     ecx, 1
.find:
    cmp     ecx, r13d
    jge     .findd
    movsxd  rax, ecx
    cmp     [r15 + rax*4], edx
    jle     .fn
    mov     edx, [r15 + rax*4]
    mov     r8d, ecx
.fn:
    inc     ecx
    jmp     .find
.findd:
    movsxd  rax, r8d
    mov     ecx, [r15 + rax*4]
    mov     [r14], ecx
    movsxd  rdi, ecx
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     r9, rax
    mov     r10d, [r14]
    dec     r10d
    mov     r11d, r8d
.fill:
    cmp     r11d, -1
    je      .filld
    movsxd  rax, r11d
    mov     edx, [r12 + rax*4]
    movsxd  rcx, r10d
    mov     [r9 + rcx*4], edx
    dec     r10d
    mov     edx, [rbx + rax*4]
    mov     r11d, edx
    jmp     .fill
.filld:
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.null:
    xor     eax, eax
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .bss
align 4
dp368: resd 2048
pre368: resd 2048