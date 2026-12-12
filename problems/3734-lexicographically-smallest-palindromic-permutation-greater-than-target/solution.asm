; LeetCode 3734. Lexicographically Smallest Palindromic Permutation Greater Than Target
; char* lexPalindromicPermutation(char* s, char* target)
;
default rel

section .bss
align 4
ct4:    resd 26
mch4:   resd 4
hb4:    resb 160
ob4:    resb 512

section .text

; ---- 由 hb4（长度 r15）与 mch4 拼出回文到 ob4 ----
buildout:
    lea     rsi, [rel hb4]
    lea     rdi, [rel ob4]
    xor     ecx, ecx
.c1:
    cmp     rcx, r15
    jge     .c1d
    mov     al, [rsi + rcx]
    mov     [rdi + rcx], al
    inc     rcx
    jmp     .c1
.c1d:
    mov     eax, [rel mch4]
    cmp     eax, -1
    je      .c2
    add     eax, 97
    movsxd  rdx, ecx
    mov     [rdi + rdx], al
    inc     ecx
.c2:
    xor     edx, edx
.c3:
    cmp     rdx, r15
    jge     .c3d
    mov     eax, r15d
    dec     eax
    sub     eax, edx
    cdqe
    mov     r8b, [rsi + rax]
    movsxd  r9, ecx
    mov     [rdi + r9], r8b
    inc     ecx
    inc     edx
    jmp     .c3
.c3d:
    movsxd  r9, ecx
    mov     byte [rdi + r9], 0
    ret

global lexPalindromicPermutation
lexPalindromicPermutation:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    xor     eax, eax
.sl:
    cmp     byte [r12 + rax], 0
    je      .sd
    inc     rax
    jmp     .sl
.sd:
    mov     r14, rax
    lea     rdi, [rel ct4]
    mov     ecx, 26
    xor     eax, eax
    rep stosd
    xor     ecx, ecx
.cn:
    cmp     rcx, r14
    jge     .cnd
    movzx   eax, byte [r12 + rcx]
    sub     eax, 97
    lea     rsi, [rel ct4]
    movsxd  rdx, eax
    inc     dword [rsi + rdx*4]
    inc     rcx
    jmp     .cn
.cnd:
    mov     dword [rel mch4], -1
    xor     ebx, ebx
    xor     ecx, ecx
.od:
    cmp     ecx, 26
    jge     .odd
    lea     rsi, [rel ct4]
    movsxd  rdx, ecx
    mov     eax, [rsi + rdx*4]
    test    eax, 1
    jz      .ev
    inc     ebx
    mov     [rel mch4], ecx
.ev:
    shr     eax, 1
    mov     [rsi + rdx*4], eax
    inc     ecx
    jmp     .od
.odd:
    lea     rdi, [rel ob4]
    mov     byte [rdi], 0
    cmp     ebx, 1
    jg      .empty
    mov     rax, r14
    shr     rax, 1
    mov     r15, rax
    xor     ebx, ebx
    xor     ebp, ebp
.lp:
    cmp     rbx, r15
    jge     .mid
    movzx   eax, byte [r13 + rbx]
    sub     eax, 97
    inc     eax
    lea     rsi, [rel ct4]
.try:
    cmp     eax, 26
    jge     .ext
    movsxd  rdx, eax
    cmp     dword [rsi + rdx*4], 0
    jg      .found
    inc     eax
    jmp     .try
.ext:
    lea     rsi, [rel ct4]
    movzx   eax, byte [r13 + rbx]
    sub     eax, 97
    movsxd  rdx, eax
    cmp     dword [rsi + rdx*4], 0
    jle     .mid
    dec     dword [rsi + rdx*4]
    inc     rbx
    jmp     .lp
.found:
    mov     r8d, eax
    xor     ecx, ecx
.cpa:
    cmp     rcx, rbx
    jge     .cpb
    mov     al, [r13 + rcx]
    lea     rdi, [rel hb4]
    mov     [rdi + rcx], al
    inc     rcx
    jmp     .cpa
.cpb:
    mov     eax, r8d
    add     eax, 97
    lea     rdi, [rel hb4]
    movsxd  rdx, ebx
    mov     [rdi + rdx], al
    lea     rsi, [rel ct4]
    movsxd  rdx, r8d
    dec     dword [rsi + rdx*4]
    mov     r9d, ebx
    inc     r9d
    xor     ecx, ecx
.chl:
    cmp     ecx, 26
    jge     .chd
    movsxd  rdx, ecx
    mov     r10d, [rsi + rdx*4]
.fill:
    test    r10d, r10d
    jz      .chn
    cmp     r9d, r15d
    jge     .chn
    mov     r11d, ecx
    add     r11d, 97
    lea     rdi, [rel hb4]
    movsxd  rdx, r9d
    mov     [rdi + rdx], r11b
    inc     r9d
    dec     r10d
    jmp     .fill
.chn:
    inc     ecx
    jmp     .chl
.chd:
    lea     rsi, [rel ct4]
    movsxd  rdx, r8d
    inc     dword [rsi + rdx*4]
    call    buildout
    mov     ebp, 1
    jmp     .ext
.mid:
    mov     eax, [rel mch4]
    cmp     eax, -1
    je      .fin
    lea     rsi, [rel ct4]
    xor     ecx, ecx
.zl:
    cmp     ecx, 26
    jge     .zld
    movsxd  rdx, ecx
    cmp     dword [rsi + rdx*4], 0
    jne     .fin
    inc     ecx
    jmp     .zl
.zld:
    mov     rdx, r15
    movzx   eax, byte [r13 + rdx]
    mov     ecx, [rel mch4]
    add     ecx, 97
    cmp     ecx, eax
    jle     .fin
    xor     ecx, ecx
.hcp:
    cmp     rcx, r15
    jge     .hcpd
    mov     al, [r13 + rcx]
    lea     rdi, [rel hb4]
    mov     [rdi + rcx], al
    inc     rcx
    jmp     .hcp
.hcpd:
    call    buildout
    mov     ebp, 1
.fin:
    test    ebp, ebp
    jz      .empty
    lea     rax, [rel ob4]
    jmp     .ret
.empty:
    lea     rdi, [rel ob4]
    mov     byte [rdi], 0
    lea     rax, [rel ob4]
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
