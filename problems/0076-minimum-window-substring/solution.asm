; LeetCode 76. Minimum Window Substring
; char *minWindow(char *s, char *t)

default rel

extern malloc

section .bss
align 8
mw_need:     resd 256
mw_have:     resd 256
mw_required: resd 1

section .text

global minWindow
minWindow:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     r12, rdi
    mov     r13, rsi

    lea     rdi, [rel mw_need]
    xor     eax, eax
    mov     ecx, 256
    rep stosd
    lea     rdi, [rel mw_have]
    xor     eax, eax
    mov     ecx, 256
    rep stosd
    mov     dword [rel mw_required], 0

    xor     ecx, ecx
.tl:
    movsxd  rax, ecx
    movzx   edx, byte [r13 + rax]
    test    dl, dl
    jz      .tld
    movsxd  rdx, edx
    lea     rsi, [rel mw_need]
    mov     eax, [rsi + rdx*4]
    inc     eax
    mov     [rsi + rdx*4], eax
    cmp     eax, 1
    jne     .tn
    inc     dword [rel mw_required]
.tn:
    inc     ecx
    jmp     .tl
.tld:
    mov     [rsp + 8], ecx        ; len(t)
    xor     ecx, ecx
.sl:
    movsxd  rax, ecx
    cmp     byte [r12 + rax], 0
    je      .sld
    inc     ecx
    jmp     .sl
.sld:
    mov     [rsp + 4], ecx        ; len(s)

    xor     ebx, ebx              ; formed
    xor     r14d, r14d            ; l
    xor     r15d, r15d
    mov     r15d, 0x7fffffff      ; best_len
    mov     dword [rsp], 0        ; best_start
    xor     ebp, ebp              ; r
.rl:
    cmp     ebp, [rsp + 4]
    jge     .sweep_done
    movsxd  rax, ebp
    movzx   edx, byte [r12 + rax]
    lea     rsi, [rel mw_need]
    movsxd  rdx, edx
    mov     eax, [rsi + rdx*4]
    test    eax, eax
    jz      .adv
    lea     rdi, [rel mw_have]
    mov     ecx, [rdi + rdx*4]
    inc     ecx
    mov     [rdi + rdx*4], ecx
    cmp     ecx, eax
    jne     .adv
    inc     ebx
.adv:
.wh:
    mov     eax, [rel mw_required]
    cmp     ebx, eax
    jne     .nxt
    mov     eax, ebp
    sub     eax, r14d
    inc     eax
    cmp     eax, r15d
    jge     .shr
    mov     r15d, eax
    mov     [rsp], r14d
.shr:
    movsxd  rax, r14d
    movzx   edx, byte [r12 + rax]
    lea     rsi, [rel mw_need]
    movsxd  rdx, edx
    mov     ecx, [rsi + rdx*4]
    test    ecx, ecx
    jz      .ladv
    lea     rdi, [rel mw_have]
    mov     eax, [rdi + rdx*4]
    cmp     eax, ecx
    jne     .ldec
    dec     ebx
.ldec:
    dec     dword [rdi + rdx*4]
.ladv:
    inc     r14d
    jmp     .wh
.nxt:
    inc     ebp
    jmp     .rl

.sweep_done:
    mov     eax, r15d
    cmp     eax, 0x7fffffff
    jne     .found
    mov     edi, 1
    call    malloc wrt ..plt
    mov     byte [rax], 0
    jmp     .out
.found:
    mov     edi, r15d
    inc     edi
    call    malloc wrt ..plt
    mov     rdi, rax
    mov     ecx, [rsp]
    xor     edx, edx
.cp:
    cmp     edx, r15d
    jge     .cpd
    movsxd  rax, ecx
    add     eax, edx
    movsxd  rax, eax
    movzx   esi, byte [r12 + rax]
    movsxd  rax, edx
    mov     [rdi + rax], sil
    inc     edx
    jmp     .cp
.cpd:
    movsxd  rax, r15d
    mov     byte [rdi + rax], 0
    mov     rax, rdi
.out:
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
