; LeetCode 2896. Apply Operations to Make Two Strings Equal
; int minOperations(char* s1, char* s2, int x)
;
default rel

section .bss
align 4
pos9b:  resd 100005
alignb 8
dp9b:   resq 100005

section .text
global minOperations
minOperations:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi                ; s1
    mov     r12, rsi                ; s2
    movsxd  r13, edx                ; x
    xor     r14d, r14d
.len:
    cmp     byte [rbx + r14], 0
    je      .lend
    inc     r14d
    jmp     .len
.lend:
    xor     r15d, r15d              ; 不一致个数
    xor     r8d, r8d                ; 1 的总个数
    xor     ecx, ecx
.l:
    cmp     rcx, r14
    jge     .ld
    mov     al, [rbx + rcx]
    mov     dl, [r12 + rcx]
    cmp     al, '1'
    jne     .n1
    inc     r8d
.n1:
    cmp     dl, '1'
    jne     .n2
    inc     r8d
.n2:
    cmp     al, dl
    je      .n3
    lea     r9, [rel pos9b]
    mov     [r9 + r15*4], ecx
    inc     r15d
.n3:
    inc     rcx
    jmp     .l
.ld:
    test    r8d, 1
    jz      .par
    mov     eax, -1
    jmp     .ret
.par:
    test    r15d, r15d
    jnz     .go
    xor     eax, eax
    jmp     .ret
.go:
    lea     r8, [rel pos9b]
    lea     r9, [rel dp9b]
    mov     qword [r9], 0
    mov     [r9 + 8], r13
    mov     ecx, 2
.dl:
    cmp     ecx, r15d
    jg      .dd
    movsxd  rdx, ecx
    mov     eax, [r8 + rdx*4 - 4]
    sub     eax, [r8 + rdx*4 - 8]
    add     eax, eax
    movsxd  rax, eax
    cmp     rax, r13
    jle     .m1
    mov     rax, r13
.m1:
    add     rax, [r9 + rdx*8 - 16]
    mov     r10, [r9 + rdx*8 - 8]
    add     r10, r13
    cmp     rax, r10
    jle     .m2
    mov     rax, r10
.m2:
    mov     [r9 + rdx*8], rax
    inc     ecx
    jmp     .dl
.dd:
    movsxd  rdx, r15d
    mov     eax, [r9 + rdx*8]
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
