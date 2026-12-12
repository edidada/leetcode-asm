; LeetCode 3448. Count Substrings Divisible By Last Digit
; long long countSubstrings(char* s)
;
default rel

section .bss
align 8
h8c:    resq 90
h8t:    resq 90

section .text
global countSubstrings
countSubstrings:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32
    mov     r12, rdi
    lea     rdi, [rel h8c]
    mov     ecx, 90
    xor     eax, eax
    rep stosq
    lea     rdi, [rel h8t]
    mov     ecx, 90
    xor     eax, eax
    rep stosq
    lea     rbx, [rel h8c]
    lea     rbp, [rel h8t]
    xor     r14, r14
    xor     r15, r15
    xor     eax, eax
.sl:
    cmp     byte [r12 + rax], 0
    je      .sd
    inc     rax
    jmp     .sl
.sd:
    mov     r13, rax
.lp:
    cmp     r15, r13
    jge     .ld
    movzx   eax, byte [r12 + r15]
    sub     eax, 48
    mov     [rsp], eax
    mov     r8d, 1
.dl:
    cmp     r8d, 9
    jg      .dd
    lea     r9d, [r8d - 1]
    imul    r9d, 9
    xor     ecx, ecx
.ct:
    cmp     ecx, 9
    jge     .ctd
    lea     eax, [r9d + ecx]
    cdqe
    mov     qword [rbp + rax*8], 0
    inc     ecx
    jmp     .ct
.ctd:
    xor     ecx, ecx
.rl:
    cmp     ecx, r8d
    jge     .rd
    lea     eax, [r9d + ecx]
    cdqe
    mov     r10, [rbx + rax*8]
    test    r10, r10
    jz      .rn
    lea     eax, [rcx + rcx*4]
    add     eax, eax
    add     eax, [rsp]
    xor     edx, edx
    div     r8d
    mov     eax, edx
    add     eax, r9d
    cdqe
    add     [rbp + rax*8], r10
.rn:
    inc     ecx
    jmp     .rl
.rd:
    mov     eax, [rsp]
    xor     edx, edx
    div     r8d
    add     edx, r9d
    movsxd  rdx, edx
    inc     qword [rbp + rdx*8]
    mov     eax, [rsp]
    test    eax, eax
    jz      .cpq
    cmp     eax, r8d
    jne     .cpq
    movsxd  rdx, r9d
    mov     rax, [rbp + rdx*8]
    add     r14, rax
.cpq:
    xor     ecx, ecx
.cq:
    cmp     ecx, 9
    jge     .cqd
    lea     eax, [r9d + ecx]
    cdqe
    mov     rdx, [rbp + rax*8]
    mov     [rbx + rax*8], rdx
    inc     ecx
    jmp     .cq
.cqd:
    inc     r8d
    jmp     .dl
.dd:
    inc     r15
    jmp     .lp
.ld:
    mov     rax, r14
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
