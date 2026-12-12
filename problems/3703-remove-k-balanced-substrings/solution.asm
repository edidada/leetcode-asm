; LeetCode 3703. Remove K-Balanced Substrings
; char* removeSubstring(char* s, int k)
;
default rel

section .bss
sb7:    resb 100005
op7:    resd 100005
cl7:    resd 100005
ob7:    resb 100005

section .text
global removeSubstring
removeSubstring:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    xor     eax, eax
.sl:
    cmp     byte [r12 + rax], 0
    je      .sd
    inc     rax
    jmp     .sl
.sd:
    mov     r14, rax
    xor     r15d, r15d
    xor     ebx, ebx
.lp:
    cmp     rbx, r14
    jge     .lpd
    xor     ecx, ecx
    xor     r8d, r8d
    test    r15d, r15d
    jz      .first
    mov     eax, r15d
    dec     eax
    cdqe
    lea     rdi, [rel op7]
    mov     ecx, [rdi + rax*4]
    lea     rdi, [rel cl7]
    mov     r8d, [rdi + rax*4]
.first:
    movzx   eax, byte [r12 + rbx]
    movsxd  rdx, r15d
    lea     rdi, [rel sb7]
    mov     [rdi + rdx], al
    cmp     al, 40
    jne     .close
    inc     ecx
    xor     r8d, r8d
    jmp     .st
.close:
    inc     r8d
    xor     ecx, ecx
.st:
    lea     rax, [rel op7]
    mov     [rax + rdx*4], ecx
    lea     rax, [rel cl7]
    mov     [rax + rdx*4], r8d
    inc     r15d
.ck:
    mov     eax, r13d
    add     eax, eax
    cmp     r15d, eax
    jl      .nxt
    mov     eax, r15d
    dec     eax
    cdqe
    lea     rdx, [rel cl7]
    cmp     dword [rdx + rax*4], r13d
    jl      .nxt
    mov     eax, r15d
    sub     eax, r13d
    dec     eax
    cdqe
    lea     rdx, [rel op7]
    cmp     dword [rdx + rax*4], r13d
    jl      .nxt
    mov     eax, r13d
    add     eax, eax
    sub     r15d, eax
    jmp     .ck
.nxt:
    inc     rbx
    jmp     .lp
.lpd:
    lea     rdi, [rel ob7]
    lea     rsi, [rel sb7]
    xor     ecx, ecx
.cp:
    cmp     ecx, r15d
    jge     .cpd
    mov     al, [rsi + rcx]
    mov     [rdi + rcx], al
    inc     ecx
    jmp     .cp
.cpd:
    mov     byte [rdi + rcx], 0
    lea     rax, [rel ob7]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
