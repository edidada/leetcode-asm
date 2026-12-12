; LeetCode 3722. Lexicographically Smallest String After Reverse
; char* lexSmallest(char* s)
;
default rel

section .bss
bs2:    resb 1100
cs2:    resb 1100

section .text

; ---- 若 cs2 比 bs2 小则复制过去（长度 r13） ----
takebest:
    lea     rsi, [rel cs2]
    lea     rdi, [rel bs2]
    xor     ecx, ecx
.cmp:
    cmp     rcx, r13
    jge     .ret
    mov     al, [rsi + rcx]
    mov     dl, [rdi + rcx]
    cmp     al, dl
    jb      .copy
    ja      .ret
    inc     rcx
    jmp     .cmp
.copy:
    xor     ecx, ecx
.cp2:
    cmp     rcx, r13
    jge     .ret
    mov     al, [rsi + rcx]
    mov     [rdi + rcx], al
    inc     rcx
    jmp     .cp2
.ret:
    ret

global lexSmallest
lexSmallest:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    xor     eax, eax
.sl:
    cmp     byte [r12 + rax], 0
    je      .sd
    inc     rax
    jmp     .sl
.sd:
    mov     r13, rax
    lea     rdi, [rel bs2]
    xor     ecx, ecx
.cp0:
    cmp     rcx, r13
    jge     .cp0d
    mov     al, [r12 + rcx]
    mov     [rdi + rcx], al
    inc     rcx
    jmp     .cp0
.cp0d:
    mov     byte [rdi + rcx], 0
    xor     r14, r14
.kl:
    inc     r14
    cmp     r14, r13
    jg      .kd
    xor     rcx, rcx
.al:
    cmp     rcx, r14
    jge     .a2
    mov     rax, r14
    dec     rax
    sub     rax, rcx
    mov     dl, [r12 + rax]
    lea     rdi, [rel cs2]
    mov     [rdi + rcx], dl
    inc     rcx
    jmp     .al
.a2:
    cmp     rcx, r13
    jge     .a3
    mov     dl, [r12 + rcx]
    lea     rdi, [rel cs2]
    mov     [rdi + rcx], dl
    inc     rcx
    jmp     .a2
.a3:
    lea     rdi, [rel cs2]
    mov     byte [rdi + r13], 0
    call    takebest
    mov     rax, r13
    sub     rax, r14
    xor     rcx, rcx
.bl:
    cmp     rcx, rax
    jge     .b2
    mov     dl, [r12 + rcx]
    lea     rdi, [rel cs2]
    mov     [rdi + rcx], dl
    inc     rcx
    jmp     .bl
.b2:
    cmp     rcx, r13
    jge     .b3
    mov     rdx, r13
    add     rdx, rax
    dec     rdx
    sub     rdx, rcx
    mov     dl, [r12 + rdx]
    lea     rdi, [rel cs2]
    mov     [rdi + rcx], dl
    inc     rcx
    jmp     .b2
.b3:
    lea     rdi, [rel cs2]
    mov     byte [rdi + r13], 0
    call    takebest
    jmp     .kl
.kd:
    lea     rax, [rel bs2]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
