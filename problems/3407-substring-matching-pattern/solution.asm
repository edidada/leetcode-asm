; LeetCode 3407. Substring Matching Pattern
; bool hasMatch(char *s, char *p)
; p 中恰好有一个 '*'，把它拆成前缀 pre 和后缀 suf：
; 需要 pre 在 s 中某个位置 i 出现，且 suf 在 i + |pre| 之后（含）出现。
;
; System V AMD64 ABI: rdi = s, rsi = p

default rel

section .text
global hasMatch
hasMatch:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r13, rsi                    ; p
    xor     ecx, ecx
.find:
    cmp     byte [r13 + rcx], 0
    je      .no_star
    cmp     byte [r13 + rcx], '*'
    je      .found
    inc     ecx
    jmp     .find
.found:
    mov     r14d, ecx                   ; |pre|
    lea     r8d, [rcx + 1]              ; suf 在 p 中的起点
    xor     r9d, r9d
.slen:
    lea     eax, [r8 + r9]
    cmp     byte [r13 + rax], 0
    je      .slen_done
    inc     r9d
    jmp     .slen
.slen_done:
    mov     r15d, r9d                   ; |suf|
    xor     r10d, r10d
.len_s:
    cmp     byte [rdi + r10], 0
    je      .len_s_done
    inc     r10d
    jmp     .len_s
.len_s_done:
    mov     r12d, r10d                  ; n
    mov     eax, r14d
    add     eax, r15d
    cmp     eax, r12d
    jg      .false                      ; 前后缀无法放不下
    xor     ebx, ebx                    ; i
.outer:
    mov     eax, r12d
    sub     eax, r14d
    cmp     ebx, eax
    jg      .false
    xor     r9d, r9d
.pre:
    cmp     r9d, r14d
    jge     .pre_ok
    lea     eax, [rbx + r9]
    mov     al, byte [rdi + rax]
    mov     dl, byte [r13 + r9]
    cmp     al, dl
    jne     .next_i
    inc     r9d
    jmp     .pre
.pre_ok:
    lea     ebp, [rbx + r14]            ; j 从 i + |pre| 开始
.suf_try:
    mov     eax, r12d
    sub     eax, r15d
    cmp     ebp, eax
    jg      .next_i
    xor     r9d, r9d
.suf_cmp:
    cmp     r9d, r15d
    jge     .true
    lea     eax, [rbp + r9]
    mov     al, byte [rdi + rax]
    lea     ecx, [r8 + r9]
    mov     dl, byte [r13 + rcx]
    cmp     al, dl
    jne     .next_j
    inc     r9d
    jmp     .suf_cmp
.next_j:
    inc     ebp
    jmp     .suf_try
.next_i:
    inc     ebx
    jmp     .outer
.true:
    mov     eax, 1
    jmp     .out
.false:
    xor     eax, eax
    jmp     .out
.no_star:
    xor     ecx, ecx
.eq:
    mov     al, byte [rdi + rcx]
    mov     dl, byte [r13 + rcx]
    cmp     al, dl
    jne     .ne
    test    al, al
    jz      .true
    inc     ecx
    jmp     .eq
.ne:
    xor     eax, eax
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
