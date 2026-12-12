; LeetCode 3747. Count Distinct Integers After Removing Zeros
; long long countDistinct(long long n)
;
default rel

section .bss
dg7:    resb 32

section .text
global countDistinct
countDistinct:
    push    rbx
    push    r12
    push    r13
    lea     rsi, [rel dg7]
    mov     rax, rdi
    mov     r8, 10
    xor     ecx, ecx
.dv:
    xor     edx, edx
    div     r8
    mov     [rsi + rcx], dl
    inc     ecx
    test    rax, rax
    jnz     .dv
    mov     r12d, ecx
    xor     r13, r13
    mov     rax, 1
    mov     ecx, 1
.pw:
    cmp     ecx, r12d
    jge     .pwd
    imul    rax, rax, 9
    add     r13, rax
    inc     ecx
    jmp     .pw
.pwd:
    xor     ecx, ecx
.pos:
    cmp     ecx, r12d
    jge     .od
    mov     eax, r12d
    dec     eax
    sub     eax, ecx
    movsxd  rdx, eax
    movzx   ebx, byte [rsi + rdx]
    mov     edx, ebx
    dec     edx
    test    edx, edx
    jle     .no
    movsxd  rdx, edx
    mov     r8, 1
    mov     r9d, eax
.pw2:
    test    r9d, r9d
    jz      .pw2d
    imul    r8, r8, 9
    dec     r9d
    jmp     .pw2
.pw2d:
    imul    rdx, r8
    add     r13, rdx
.no:
    test    ebx, ebx
    jz      .fin
    inc     ecx
    jmp     .pos
.od:
    inc     r13
.fin:
    mov     rax, r13
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
