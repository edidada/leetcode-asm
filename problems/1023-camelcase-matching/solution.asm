; LeetCode 1023. Camelcase Matching
; bool* camelMatch(char** queries, int queriesSize, char* pattern, int* returnSize)
;
; 双指针：query 里的大写字母必须与 pattern 当前位一一对应，
; 小写字母可以跳过；最后 pattern 必须恰好匹配完。

extern malloc

section .text
global camelMatch
camelMatch:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx
    mov     r14, rcx
    xor     eax, eax
.pl:
    cmp     byte [r13 + rax], 0
    je      .pld
    inc     eax
    jmp     .pl
.pld:
    mov     r15d, eax
    movsxd  rdi, r12d
    call    malloc wrt ..plt
    mov     [rsp], rax
    mov     [r14], r12d
    xor     r8d, r8d
.ql:
    cmp     r8d, r12d
    jge     .qld
    movsxd  rax, r8d
    mov     rsi, [rbx + rax*8]
    xor     r9d, r9d
    xor     r10d, r10d
.qc:
    movsxd  rax, r9d
    movzx   edx, byte [rsi + rax]
    test    edx, edx
    jz      .qend
    cmp     edx, 65
    jb      .lower
    cmp     edx, 90
    ja      .lower
    movsxd  rax, r10d
    movzx   ecx, byte [r13 + rax]
    cmp     ecx, edx
    jne     .qzero
    inc     r10d
    jmp     .qn
.lower:
    movsxd  rax, r10d
    movzx   ecx, byte [r13 + rax]
    cmp     ecx, edx
    jne     .qn
    inc     r10d
.qn:
    inc     r9d
    jmp     .qc
.qend:
    cmp     r10d, r15d
    jne     .qzero
    mov     eax, 1
    jmp     .qst
.qzero:
    xor     eax, eax
.qst:
    mov     ecx, r8d
    movsxd  rcx, ecx
    mov     rdx, [rsp]
    mov     [rdx + rcx], al
    inc     r8d
    jmp     .ql
.qld:
    mov     rax, [rsp]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits