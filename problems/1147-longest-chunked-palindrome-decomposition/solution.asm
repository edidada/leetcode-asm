; LeetCode 1147. Longest Chunked Palindrome Decomposition
; int longestDecomposition(char* text)
;
; 双指针 + 贪心：从两端各取长度 len 的片段比较，一旦相等就把它算作两段，
; 指针内收继续；最后中间若还剩内容再算一段。

section .text
global longestDecomposition
longestDecomposition:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    xor     ecx, ecx
.sl:
    cmp     byte [rbx + rcx], 0
    je      .sd
    inc     ecx
    jmp     .sl
.sd:
    mov     r12d, ecx
    xor     r13d, r13d
    mov     r14d, r12d
    dec     r14d
    xor     r15d, r15d

.outer:
    cmp     r13d, r14d
    jg      .outd
    mov     ecx, 1
.try:
    mov     eax, r13d
    add     eax, ecx
    cmp     eax, r14d
    jg      .final
    xor     r8d, r8d
.cmp:
    cmp     r8d, ecx
    jge     .match
    mov     eax, r13d
    add     eax, r8d
    cdqe
    movzx   edx, byte [rbx + rax]
    mov     eax, r14d
    sub     eax, ecx
    inc     eax
    add     eax, r8d
    cdqe
    movzx   esi, byte [rbx + rax]
    cmp     dl, sil
    jne     .nomatch
    inc     r8d
    jmp     .cmp
.match:
    add     r15d, 2
    add     r13d, ecx
    sub     r14d, ecx
    jmp     .outer
.nomatch:
    inc     ecx
    jmp     .try
.final:
    inc     r15d
    jmp     .outd
.outd:
    mov     eax, r15d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits