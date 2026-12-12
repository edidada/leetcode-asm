; LeetCode 3458. Select K Disjoint Special Substrings
; bool maxSubstringLength(char* s, int k)
;
default rel

section .text
global maxSubstringLength
maxSubstringLength:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 480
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
    xor     ecx, ecx
.ini:
    cmp     ecx, 26
    jge     .inid
    mov     dword [rsp + rcx*4], -1
    mov     dword [rsp + 104 + rcx*4], -1
    inc     ecx
    jmp     .ini
.inid:
    xor     rcx, rcx
.sc:
    cmp     rcx, r14
    jge     .scd
    movzx   eax, byte [r12 + rcx]
    sub     eax, 97
    cdqe
    cmp     dword [rsp + rax*4], 0
    jge     .sc2
    mov     [rsp + rax*4], ecx
.sc2:
    mov     [rsp + 104 + rax*4], ecx
    inc     rcx
    jmp     .sc
.scd:
    mov     dword [rsp + 430], 0
    xor     r15d, r15d
.c1:
    cmp     r15d, 26
    jge     .c1d
    movsxd  rax, r15d
    mov     ecx, [rsp + rax*4]
    test    ecx, ecx
    js      .c1n
    mov     ebp, [rsp + 104 + rax*4]
.ex:
    mov     r8d, ecx
    xor     r9d, r9d
.l1:
    cmp     r8d, ebp
    jg      .l1d
    movzx   eax, byte [r12 + r8]
    sub     eax, 97
    cdqe
    mov     edx, [rsp + 104 + rax*4]
    cmp     edx, ebp
    jle     .l1n
    mov     ebp, edx
    mov     r9d, 1
.l1n:
    inc     r8d
    jmp     .l1
.l1d:
    test    r9d, r9d
    jnz     .ex
    mov     r8d, ecx
.vl:
    cmp     r8d, ebp
    jg      .vd
    movzx   eax, byte [r12 + r8]
    sub     eax, 97
    cdqe
    cmp     dword [rsp + rax*4], ecx
    jl      .c1n
    inc     r8d
    jmp     .vl
.vd:
    test    ecx, ecx
    jnz     .ok1
    mov     eax, r14d
    dec     eax
    cmp     ebp, eax
    jge     .c1n
.ok1:
    movsxd  rdx, dword [rsp + 430]
    mov     [rsp + 220 + rdx*4], ecx
    mov     [rsp + 324 + rdx*4], ebp
    inc     dword [rsp + 430]
.c1n:
    inc     r15d
    jmp     .c1
.c1d:
    mov     r9d, [rsp + 430]
    xor     r8d, r8d
.os:
    cmp     r8d, r9d
    jge     .osd
    mov     r10d, r8d
    lea     ecx, [r8d + 1]
.is:
    cmp     ecx, r9d
    jge     .isd
    movsxd  rdx, ecx
    movsxd  rax, r10d
    mov     eax, [rsp + 324 + rax*4]
    cmp     dword [rsp + 324 + rdx*4], eax
    jge     .isn
    mov     r10d, ecx
.isn:
    inc     ecx
    jmp     .is
.isd:
    cmp     r10d, r8d
    je      .osn
    movsxd  rdx, r8d
    movsxd  rax, r10d
    mov     ecx, [rsp + 220 + rdx*4]
    mov     esi, [rsp + 324 + rdx*4]
    mov     edi, [rsp + 220 + rax*4]
    mov     ebx, [rsp + 324 + rax*4]
    mov     [rsp + 220 + rdx*4], edi
    mov     [rsp + 324 + rdx*4], ebx
    mov     [rsp + 220 + rax*4], ecx
    mov     [rsp + 324 + rax*4], esi
.osn:
    inc     r8d
    jmp     .os
.osd:
    xor     r8d, r8d
    xor     r10d, r10d
    mov     r11d, -1
.gl:
    cmp     r8d, r9d
    jge     .gld
    movsxd  rdx, r8d
    mov     eax, [rsp + 220 + rdx*4]
    cmp     eax, r11d
    jle     .gn
    inc     r10d
    mov     r11d, [rsp + 324 + rdx*4]
.gn:
    inc     r8d
    jmp     .gl
.gld:
    xor     eax, eax
    cmp     r10d, r13d
    jl      .fin
    mov     eax, 1
.fin:
    add     rsp, 480
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
