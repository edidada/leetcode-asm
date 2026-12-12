; LeetCode 3720. Lexicographically Smallest Permutation Greater Than Target
; char* lexGreaterPermutation(char* s, char* target)
;
default rel

section .bss
align 4
c0:     resd 26
oc0:    resb 512

section .text
global lexGreaterPermutation
lexGreaterPermutation:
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
    lea     rdi, [rel c0]
    mov     ecx, 26
    xor     eax, eax
    rep stosd
    xor     rcx, rcx
.fl:
    cmp     rcx, r14
    jge     .fld
    movzx   eax, byte [r12 + rcx]
    sub     eax, 97
    lea     rsi, [rel c0]
    movsxd  rdx, eax
    inc     dword [rsi + rdx*4]
    inc     rcx
    jmp     .fl
.fld:
    lea     rdi, [rel oc0]
    mov     byte [rdi], 0
    xor     ebx, ebx
    xor     ebp, ebp
.ol:
    cmp     rbx, r14
    jge     .fend
    lea     rsi, [rel c0]
    movzx   eax, byte [r13 + rbx]
    sub     eax, 97
    inc     eax
.try:
    cmp     eax, 26
    jge     .ext
    movsxd  rdx, eax
    cmp     dword [rsi + rdx*4], 0
    jg      .found
    inc     eax
    jmp     .try
.ext:
    lea     rsi, [rel c0]
    movzx   eax, byte [r13 + rbx]
    sub     eax, 97
    movsxd  rdx, eax
    cmp     dword [rsi + rdx*4], 0
    jle     .fend
    dec     dword [rsi + rdx*4]
    inc     rbx
    jmp     .ol
.found:
    mov     r15d, eax
    xor     r10d, r10d
.cpa:
    cmp     r10d, ebx
    jge     .cpb
    movsxd  rdx, r10d
    mov     al, [r13 + rdx]
    lea     rdi, [rel oc0]
    mov     [rdi + rdx], al
    inc     r10d
    jmp     .cpa
.cpb:
    mov     eax, r15d
    add     eax, 97
    lea     rdi, [rel oc0]
    movsxd  rdx, r10d
    mov     [rdi + rdx], al
    inc     r10d
    lea     rsi, [rel c0]
    movsxd  rdx, r15d
    dec     dword [rsi + rdx*4]
    xor     ecx, ecx
.chl:
    cmp     ecx, 26
    jge     .chd
    movsxd  rdx, ecx
    mov     r11d, [rsi + rdx*4]
.fill:
    test    r11d, r11d
    jz      .chnext
    mov     r8d, ecx
    add     r8d, 97
    lea     rdi, [rel oc0]
    movsxd  rdx, r10d
    mov     [rdi + rdx], r8b
    inc     r10d
    dec     r11d
    jmp     .fill
.chnext:
    inc     ecx
    jmp     .chl
.chd:
    lea     rdi, [rel oc0]
    movsxd  rdx, r10d
    mov     byte [rdi + rdx], 0
    mov     ebp, 1
    lea     rsi, [rel c0]
    movsxd  rdx, r15d
    inc     dword [rsi + rdx*4]
    jmp     .ext
.fend:
    test    ebp, ebp
    jnz     .fin
    lea     rdi, [rel oc0]
    mov     byte [rdi], 0
.fin:
    lea     rax, [rel oc0]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
