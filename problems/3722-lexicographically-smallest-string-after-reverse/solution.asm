; LeetCode 3722. Lexicographically Smallest String After Reverse
; char *lexSmallestString(char *s)
; 枚举“反转前 k 个”与“反转后 k 个”共 2n 种方案，逐一与当前最优串比较取字典序最小者。
;
; System V AMD64 ABI

default rel

section .bss
align 8
ls_best:
    resb 1024
ls_tmp:
    resb 1024

section .text
global lexSmallestString
lexSmallestString:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    ; 求长度
    xor     eax, eax
.len:
    cmp     byte [rdi + rax], 0
    je      .len_done
    inc     eax
    jmp     .len
.len_done:
    mov     r12d, eax
    mov     rbx, rdi
    lea     r13, [rel ls_best]
    lea     r14, [rel ls_tmp]
    ; best = s
    xor     ecx, ecx
.copy_best:
    mov     al, byte [rbx + rcx]
    mov     byte [r13 + rcx], al
    test    al, al
    jz      .side_setup
    inc     ecx
    jmp     .copy_best
.side_setup:
    xor     r15d, r15d
.side:
    cmp     r15d, 2
    jge     .done
    mov     ebp, 1
.kloop:
    cmp     ebp, r12d
    jg      .next_side
    xor     ecx, ecx
.build:
    cmp     ecx, r12d
    jge     .built
    test    r15d, r15d
    jnz     .build_suffix
    cmp     ecx, ebp
    jge     .plain_pre
    mov     eax, ebp
    dec     eax
    sub     eax, ecx
    jmp     .store
.plain_pre:
    mov     eax, ecx
    jmp     .store
.build_suffix:
    mov     eax, r12d
    sub     eax, ebp
    cmp     ecx, eax
    jl      .plain_suf
    mov     edx, r12d
    shl     edx, 1
    sub     edx, ebp
    dec     edx
    sub     edx, ecx
    mov     eax, edx
    jmp     .store
.plain_suf:
    mov     eax, ecx
.store:
    mov     dl, byte [rbx + rax]
    mov     byte [r14 + rcx], dl
    inc     ecx
    jmp     .build
.built:
    mov     byte [r14 + r12], 0
    ; 比较 tmp 与 best
    xor     ecx, ecx
.cmp:
    cmp     ecx, r12d
    jge     .knext
    mov     al, byte [r14 + rcx]
    mov     dl, byte [r13 + rcx]
    cmp     al, dl
    jb      .replace
    ja      .knext
    inc     ecx
    jmp     .cmp
.replace:
    xor     ecx, ecx
.rep_loop:
    mov     al, byte [r14 + rcx]
    mov     byte [r13 + rcx], al
    inc     ecx
    cmp     ecx, r12d
    jle     .rep_loop
.knext:
    inc     ebp
    jmp     .kloop
.next_side:
    inc     r15d
    jmp     .side
.done:
    mov     rax, r13
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
