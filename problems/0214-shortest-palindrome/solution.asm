; 214. Shortest Palindrome -- KMP 求最长回文前缀
default rel
extern malloc
section .text
global shortestPalindrome
shortestPalindrome:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    xor     r13d, r13d
.len:
    cmp     byte [r12 + r13], 0
    je      .lend
    inc     r13d
    jmp     .len
.lend:
    lea     r14, [rel t214]
    xor     ecx, ecx
.cp1:
    cmp     ecx, r13d
    jge     .cp1d
    movsxd  rax, ecx
    mov     dl, [r12 + rax]
    mov     [r14 + rax], dl
    inc     ecx
    jmp     .cp1
.cp1d:
    movsxd  rax, r13d
    mov     byte [r14 + rax], '#'
    xor     ecx, ecx
.cp2:
    cmp     ecx, r13d
    jge     .cp2d
    mov     eax, r13d
    dec     eax
    sub     eax, ecx
    cdqe
    mov     dl, [r12 + rax]
    mov     r8d, r13d
    inc     r8d
    add     r8d, ecx
    movsxd  r8, r8d
    mov     [r14 + r8], dl
    inc     ecx
    jmp     .cp2
.cp2d:
    mov     eax, r13d
    add     eax, r13d
    inc     eax
    cdqe
    mov     byte [r14 + rax], 0

    lea     r15, [rel pi214]
    mov     dword [r15], 0
    xor     ebx, ebx
    mov     ecx, 1
.kmp:
    mov     eax, r13d
    add     eax, r13d
    cmp     ecx, eax
    jg      .kmpd
.back:
    test    ebx, ebx
    jz      .cmp
    movsxd  rax, ecx
    mov     dl, [r14 + rax]
    movsxd  rax, ebx
    cmp     dl, [r14 + rax]
    je      .cmp
    lea     eax, [rbx - 1]
    cdqe
    mov     ebx, [r15 + rax*4]
    jmp     .back
.cmp:
    movsxd  rax, ecx
    mov     dl, [r14 + rax]
    movsxd  rax, ebx
    cmp     dl, [r14 + rax]
    jne     .setpi
    inc     ebx
.setpi:
    movsxd  rax, ecx
    mov     [r15 + rax*4], ebx
    inc     ecx
    jmp     .kmp
.kmpd:
    mov     eax, r13d
    add     eax, r13d
    sub     eax, ebx
    mov     r15d, eax
    movsxd  rdi, eax
    inc     rdi
    call    malloc wrt ..plt
    mov     r14, rax

    mov     eax, r13d
    sub     eax, ebx
    xor     ecx, ecx
.f1:
    cmp     ecx, eax
    jge     .f1d
    mov     edx, r13d
    dec     edx
    sub     edx, ecx
    movsxd  rdx, edx
    mov     dl, [r12 + rdx]
    movsxd  r8, ecx
    mov     [r14 + r8], dl
    inc     ecx
    jmp     .f1
.f1d:
    mov     r8d, eax
    mov     ecx, ebx
.f2:
    cmp     ecx, r13d
    jge     .f2d
    movsxd  rdx, ecx
    mov     dl, [r12 + rdx]
    mov     edx, ecx
    sub     edx, ebx
    add     edx, r8d
    movsxd  rdx, edx
    mov     [r14 + rdx], dl
    inc     ecx
    jmp     .f2
.f2d:
    movsxd  rax, r15d
    mov     byte [r14 + rax], 0
    mov     rax, r14
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .bss
t214:  resb 200005
pi214: resd 200005