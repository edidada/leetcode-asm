; LeetCode 187. Repeated DNA Sequences
; char **findRepeatedDnaSequences(char *s, int *returnSize)
;
; 10 个碱基编码为 20 位整数，1 MB 计数表记录「未出现 / 一次 / 已输出」。

default rel

section .bss
align 8
seen187: resb 1048576
out187:  resq 1024
buf187:  resb 11264

section .text

global findRepeatedDnaSequences
findRepeatedDnaSequences:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     rbp, rsi
    mov     dword [rbp], 0
    lea     r13, [rel seen187]
    lea     r14, [rel out187]
    lea     r15, [rel buf187]

    xor     ecx, ecx
.len:
    cmp     byte [r12 + rcx], 0
    je      .len_done
    inc     ecx
    jmp     .len
.len_done:
    mov     r10d, ecx
    cmp     r10d, 10
    jl      .empty

    xor     r9d, r9d
    xor     ebx, ebx
.win:
    mov     eax, r10d
    sub     eax, 10
    cmp     ebx, eax
    jg      .fin
    xor     r8d, r8d
    xor     ecx, ecx
.key:
    cmp     ecx, 10
    jge     .key_done
    lea     eax, [rbx + rcx]
    movzx   edx, byte [r12 + rax]
    xor     eax, eax
    cmp     dl, 'C'
    jne     .k_g
    mov     eax, 1
    jmp     .k_acc
.k_g:
    cmp     dl, 'G'
    jne     .k_t
    mov     eax, 2
    jmp     .k_acc
.k_t:
    cmp     dl, 'T'
    jne     .k_acc
    mov     eax, 3
.k_acc:
    shl     r8d, 2
    or      r8d, eax
    inc     ecx
    jmp     .key
.key_done:
    movzx   eax, byte [r13 + r8]
    cmp     eax, 0
    jne     .maybe_out
    mov     byte [r13 + r8], 1
    jmp     .wnext
.maybe_out:
    cmp     eax, 1
    jne     .wnext
    mov     byte [r13 + r8], 2
    mov     eax, r9d
    imul    eax, eax, 11
    lea     rdi, [r15 + rax]
    mov     [r14 + r9*8], rdi
    inc     r9d
    xor     ecx, ecx
.copy:
    cmp     ecx, 10
    jge     .copy_done
    lea     eax, [rbx + rcx]
    mov     dl, [r12 + rax]
    mov     [rdi + rcx], dl
    inc     ecx
    jmp     .copy
.copy_done:
    mov     byte [rdi + 10], 0
.wnext:
    inc     ebx
    jmp     .win
.fin:
    mov     [rbp], r9d
    mov     rax, r14
    jmp     .ret
.empty:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret