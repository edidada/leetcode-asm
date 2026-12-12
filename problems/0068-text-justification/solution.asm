; LeetCode 68. Text Justification
; char **fullJustify(char **words, int wordsSize, int maxWidth, int *returnSize)

default rel

extern malloc

section .bss
align 8
tj_words:  resq 1
tj_out:    resq 1
tj_ret:    resq 1
tj_n:      resd 1
tj_w:      resd 1
tj_i:      resd 1
tj_end:    resd 1
tj_k:      resd 1
tj_chars:  resd 1
tj_line:   resd 1
tj_gaps:   resd 1
tj_base:   resd 1
tj_extra:  resd 1

section .text

; tj_copy: r9d = 词下标，r8d = 写入位置，rbx = 缓冲；返回 r8d 前进
tj_copy:
    mov     rsi, [rel tj_words]
    movsxd  rax, r9d
    mov     rsi, [rsi + rax*8]
    xor     ecx, ecx
.cw:
    movzx   eax, byte [rsi + rcx]
    test    al, al
    jz      .cwd
    movsxd  rdx, r8d
    mov     [rbx + rdx], al
    inc     r8d
    inc     ecx
    jmp     .cw
.cwd:
    ret

; tj_pad: edx = 空格数，r8d = 位置，rbx = 缓冲
tj_pad:
    test    edx, edx
    jle     .pd
    mov     ecx, edx
.p:
    movsxd  rax, r8d
    mov     byte [rbx + rax], 32
    inc     r8d
    dec     ecx
    jnz     .p
.pd:
    ret

global fullJustify
fullJustify:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     [rel tj_words], rdi
    mov     [rel tj_n], esi
    mov     [rel tj_w], edx
    mov     [rel tj_ret], rcx

    mov     edi, esi
    shl     edi, 3
    test    edi, edi
    jnz     .a
    mov     edi, 8
.a:
    call    malloc wrt ..plt
    mov     [rel tj_out], rax
    mov     dword [rel tj_i], 0
    mov     dword [rel tj_line], 0

.outer:
    mov     eax, [rel tj_i]
    cmp     eax, [rel tj_n]
    jge     .fin
    mov     dword [rel tj_chars], 0
    mov     edx, eax
.cons:
    cmp     edx, [rel tj_n]
    jge     .consd
    mov     rsi, [rel tj_words]
    movsxd  rax, edx
    mov     rsi, [rsi + rax*8]
    xor     ecx, ecx
.wl:
    movzx   eax, byte [rsi + rcx]
    test    al, al
    jz      .wld
    inc     ecx
    jmp     .wl
.wld:
    mov     eax, [rel tj_chars]
    add     eax, ecx
    mov     r8d, edx
    sub     r8d, [rel tj_i]
    mov     r11d, eax
    add     r11d, r8d
    cmp     r11d, [rel tj_w]
    jg      .consd
    mov     [rel tj_chars], eax
    inc     edx
    jmp     .cons
.consd:
    mov     [rel tj_end], edx
    mov     eax, edx
    sub     eax, [rel tj_i]
    mov     [rel tj_k], eax

    mov     edi, [rel tj_w]
    inc     edi
    call    malloc wrt ..plt
    mov     rbx, rax

    mov     eax, [rel tj_end]
    cmp     eax, [rel tj_n]
    je      .left
    cmp     dword [rel tj_k], 1
    je      .left

    mov     eax, [rel tj_w]
    sub     eax, [rel tj_chars]
    mov     ecx, [rel tj_k]
    dec     ecx
    mov     [rel tj_gaps], ecx
    xor     edx, edx
    div     ecx
    mov     [rel tj_base], eax
    mov     [rel tj_extra], edx

    xor     r8d, r8d
    mov     r9d, [rel tj_i]
.jl:
    cmp     r9d, [rel tj_end]
    jge     .jfin
    call    tj_copy
    mov     eax, [rel tj_end]
    dec     eax
    cmp     r9d, eax
    jge     .jn
    mov     edx, [rel tj_base]
    mov     ecx, r9d
    sub     ecx, [rel tj_i]
    cmp     ecx, [rel tj_extra]
    jge     .noadd
    inc     edx
.noadd:
    call    tj_pad
.jn:
    inc     r9d
    jmp     .jl
.jfin:
    movsxd  rax, r8d
    mov     byte [rbx + rax], 0
    jmp     .store

.left:
    xor     r8d, r8d
    mov     r9d, [rel tj_i]
.ll:
    cmp     r9d, [rel tj_end]
    jge     .lpad
    call    tj_copy
    mov     eax, [rel tj_end]
    dec     eax
    cmp     r9d, eax
    jge     .ln
    mov     edx, 1
    call    tj_pad
.ln:
    inc     r9d
    jmp     .ll
.lpad:
    cmp     dword [rel tj_k], 1
    jne     .dopad
    mov     eax, [rel tj_end]
    cmp     eax, [rel tj_n]
    je      .dopad
    jmp     .padskip
.dopad:
    mov     edx, [rel tj_w]
    sub     edx, r8d
    call    tj_pad
.padskip:
    movsxd  rax, r8d
    mov     byte [rbx + rax], 0

.store:
    mov     rdx, [rel tj_out]
    mov     ecx, [rel tj_line]
    movsxd  rcx, ecx
    mov     [rdx + rcx*8], rbx
    inc     dword [rel tj_line]
    mov     eax, [rel tj_end]
    mov     [rel tj_i], eax
    jmp     .outer

.fin:
    mov     eax, [rel tj_line]
    mov     rcx, [rel tj_ret]
    mov     [rcx], eax
    mov     rax, [rel tj_out]

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits


