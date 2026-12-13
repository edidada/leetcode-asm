; LeetCode 473. Matchsticks to Square
; bool makesquare(int *matchsticks, int matchsticksSize)
;
; 降序排序后回溯把火柴分到四条边，边和相等时剪枝。

default rel

section .bss
s473:    resd 15
sides473: resd 4
n473:    resd 1
t473:    resd 1

section .text

global makesquare
makesquare:
    push    rbx
    push    r12
    push    r13
    sub     rsp, 16

    mov     r12d, esi
    mov     [n473], esi
    xor     eax, eax
    xor     ecx, ecx
.sm:
    cmp     ecx, r12d
    jge     .smd
    mov     edx, [rdi + rcx*4]
    add     eax, edx
    mov     [s473 + rcx*4], edx
    inc     ecx
    jmp     .sm
.smd:
    test    eax, 3
    jnz     .no
    sar     eax, 2
    mov     [t473], eax

    ; 选择排序降序
    xor     r8d, r8d
.sso:
    cmp     r8d, r12d
    jge     .ssd
    mov     r9d, r8d
    lea     r10d, [r8 + 1]
.ssi:
    cmp     r10d, r12d
    jge     .sss
    mov     eax, [s473 + r10*4]
    cmp     eax, [s473 + r9*4]
    jle     .ssn
    mov     r9d, r10d
.ssn:
    inc     r10d
    jmp     .ssi
.sss:
    cmp     r9d, r8d
    je      .ssx
    mov     eax, [s473 + r8*4]
    mov     edx, [s473 + r9*4]
    mov     [s473 + r8*4], edx
    mov     [s473 + r9*4], eax
.ssx:
    inc     r8d
    jmp     .sso
.ssd:
    mov     dword [sides473 + 0], 0
    mov     dword [sides473 + 4], 0
    mov     dword [sides473 + 8], 0
    mov     dword [sides473 + 12], 0
    xor     edi, edi
    call    p473_dfs
    jmp     .out
.no:
    xor     eax, eax
.out:
    add     rsp, 16
    pop     r13
    pop     r12
    pop     rbx
    ret

p473_dfs:
    push    rbx
    push    r12
    push    r13
    mov     r12d, edi
    cmp     r12d, [n473]
    jne     .loop
    mov     eax, [t473]
    cmp     dword [sides473 + 0], eax
    jne     .no
    cmp     dword [sides473 + 4], eax
    jne     .no
    cmp     dword [sides473 + 8], eax
    jne     .no
    cmp     dword [sides473 + 12], eax
    jne     .no
    mov     eax, 1
    jmp     .out
.loop:
    mov     r13d, [s473 + r12*4]
    xor     ebx, ebx
.bl:
    cmp     ebx, 4
    jge     .no
    mov     eax, [sides473 + rbx*4]
    add     eax, r13d
    cmp     eax, [t473]
    jg      .bn
    test    ebx, ebx
    jz      .try
    mov     ecx, [sides473 + rbx*4 - 4]
    cmp     ecx, [sides473 + rbx*4]
    je      .bn
.try:
    mov     [sides473 + rbx*4], eax
    lea     edi, [r12 + 1]
    call    p473_dfs
    mov     ecx, [sides473 + rbx*4]
    sub     ecx, r13d
    mov     [sides473 + rbx*4], ecx
    test    eax, eax
    jnz     .out
.bn:
    inc     ebx
    jmp     .bl
.no:
    xor     eax, eax
.out:
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits