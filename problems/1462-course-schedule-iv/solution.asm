; LeetCode 1462. Course Schedule IV
; bool* checkIfPrerequisite(int numCourses, int** prerequisites, int prerequisitesSize,
;                           int* prerequisitesColSize, int** queries, int queriesSize,
;                           int* queriesColSize, int* returnSize)
;
; 每门课用 2 个 64 位字表示"可达集合"，做 bitset 版 Floyd 传递闭包。

section .bss
reach62: resq 202
ans62:   resb 100005

section .text
global checkIfPrerequisite
checkIfPrerequisite:
    push    rbp
    mov     rbp, rsp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 48

    mov     dword [rsp], edi          ; n
    mov     [rsp+8], rsi              ; prerequisites
    mov     dword [rsp+16], edx       ; prerequisitesSize
    mov     [rsp+24], r8              ; queries
    mov     dword [rsp+32], r9d       ; queriesSize
    mov     rax, [rbp+24]             ; returnSize
    mov     [rsp+40], rax

    lea     rdi, [rel reach62]
    xor     eax, eax
    mov     ecx, 202
    rep stosq

    lea     r10, [rel reach62]
    xor     ecx, ecx
.pl:
    cmp     ecx, [rsp+16]
    jge     .pld
    mov     rsi, [rsp+8]
    movsxd  rax, ecx
    mov     rsi, [rsi + rax*8]
    mov     eax, [rsi]                ; a
    mov     edx, [rsi+4]              ; b
    movsxd  r8, eax
    lea     r8, [r8 + r8]             ; 2a
    mov     r9d, edx
    shr     r9d, 6
    and     edx, 63
    mov     r11, 1
    push    rcx
    mov     ecx, edx
    shl     r11, cl
    pop     rcx
    movsxd  r9, r9d
    add     r8, r9
    or      [r10 + r8*8], r11
    inc     ecx
    jmp     .pl
.pld:
    xor     ecx, ecx
.kl:
    cmp     ecx, [rsp]
    jge     .kld
    movsxd  rax, ecx
    add     rax, rax
    mov     r14, [r10 + rax*8]
    mov     r15, [r10 + rax*8 + 8]
    mov     edx, ecx
    shr     edx, 6                    ; 字下标
    mov     r11, 1
    push    rcx
    and     ecx, 63
    shl     r11, cl
    pop     rcx
    xor     esi, esi
.il:
    cmp     esi, [rsp]
    jge     .ild
    movsxd  rax, esi
    mov     rdi, rax
    add     rdi, rdi
    movsxd  r9, edx
    add     r9, rdi                   ; 2i + word
    mov     rax, [r10 + r9*8]
    test    rax, r11
    jz      .in
    or      [r10 + rdi*8], r14
    or      [r10 + rdi*8 + 8], r15
.in:
    inc     esi
    jmp     .il
.ild:
    inc     ecx
    jmp     .kl
.kld:
    mov     r12, [rsp+24]
    mov     r13d, [rsp+32]
    lea     rbx, [rel ans62]
    xor     ecx, ecx
.ql:
    cmp     ecx, r13d
    jge     .qld
    movsxd  rax, ecx
    mov     rdx, [r12 + rax*8]
    mov     eax, [rdx]
    mov     edx, [rdx+4]
    movsxd  r8, eax
    lea     r8, [r8 + r8]
    mov     r9d, edx
    shr     r9d, 6
    and     edx, 63
    mov     r11, 1
    push    rcx
    mov     ecx, edx
    shl     r11, cl
    pop     rcx
    movsxd  r9, r9d
    add     r8, r9
    mov     rax, [r10 + r8*8]
    test    rax, r11
    setnz   al
    movzx   eax, al
    movsxd  rdx, ecx
    mov     [rbx + rdx], al
    inc     ecx
    jmp     .ql
.qld:
    mov     rax, [rsp+40]
    mov     [rax], r13d
    lea     rax, [rel ans62]
    add     rsp, 48
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
