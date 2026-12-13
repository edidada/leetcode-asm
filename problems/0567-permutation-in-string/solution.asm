; LeetCode 567. Permutation in String
; bool checkInclusion(char *s1, char *s2)
; 固定长度滑动窗口 + 字符计数比较。
;
; System V AMD64 ABI: rdi = s1, rsi = s2, 返回值 eax

default rel

section .text
global checkInclusion
checkInclusion:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    xor     r14d, r14d
.len1:
    cmp     byte [r12 + r14], 0
    je      .len1d
    inc     r14d
    jmp     .len1
.len1d:
    xor     r15d, r15d
.len2:
    cmp     byte [r13 + r15], 0
    je      .len2d
    inc     r15d
    jmp     .len2
.len2d:
    cmp     r14d, r15d
    jg      .no
    test    r14d, r14d
    jz      .yes
    lea     rbx, [rel c1567]
    lea     rbp, [rel c2567]
    xor     ecx, ecx
.z:
    mov     dword [rbx + rcx*4], 0
    mov     dword [rbp + rcx*4], 0
    inc     ecx
    cmp     ecx, 26
    jl      .z
    xor     ecx, ecx
.c1:
    cmp     ecx, r14d
    jge     .c1d
    movzx   eax, byte [r12 + rcx]
    sub     eax, 97
    inc     dword [rbx + rax*4]
    inc     ecx
    jmp     .c1
.c1d:
    xor     ecx, ecx
.c2:
    cmp     ecx, r14d
    jge     .check
    movzx   eax, byte [r13 + rcx]
    sub     eax, 97
    inc     dword [rbp + rax*4]
    inc     ecx
    jmp     .c2
.check:
    call    eq567
    test    eax, eax
    jnz     .yes
    mov     r8d, r14d               ; i
.slide:
    cmp     r8d, r15d
    jge     .no
    movsxd  rax, r8d
    movzx   edx, byte [r13 + rax]
    sub     edx, 97
    inc     dword [rbp + rdx*4]
    mov     eax, r8d
    sub     eax, r14d
    movsxd  rax, eax
    movzx   edx, byte [r13 + rax]
    sub     edx, 97
    dec     dword [rbp + rdx*4]
    call    eq567
    test    eax, eax
    jnz     .yes
    inc     r8d
    jmp     .slide
.yes:
    mov     eax, 1
    jmp     .ret
.no:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

eq567:
    lea     rbx, [rel c1567]
    lea     rbp, [rel c2567]
    xor     ecx, ecx
.cmp:
    cmp     ecx, 26
    jge     .eq
    mov     eax, [rbx + rcx*4]
    cmp     eax, [rbp + rcx*4]
    jne     .ne
    inc     ecx
    jmp     .cmp
.eq:
    mov     eax, 1
    ret
.ne:
    xor     eax, eax
    ret

section .bss
c1567: resd 26
c2567: resd 26

section .note.GNU-stack noalloc noexec nowrite progbits