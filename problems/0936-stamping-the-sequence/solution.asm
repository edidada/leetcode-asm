; 936. Stamping The Sequence
; int *movesToStamp(char *stamp, char *target, int *returnSize)
; 逆推：在 target 副本上反复把能匹配 stamp 的窗口抹成 '?'，最后判断是否全部抹掉。
default rel
section .bss
align 32
buf936: resb 1002
res936: resd 1000
section .text
global movesToStamp
movesToStamp:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    mov     r14, rdx
    lea     rbx, [rel buf936]
    xor     r15d, r15d
.ln:
    cmp     byte [r13 + r15], 0
    je      .lnd
    inc     r15d
    jmp     .ln
.lnd:
    xor     ebp, ebp
.lm:
    cmp     byte [r12 + rbp], 0
    je      .lmd
    inc     ebp
    jmp     .lm
.lmd:
    mov     dword [r14], 0
    cmp     ebp, r15d
    jg      .end
    xor     ecx, ecx
.cpy:
    cmp     ecx, r15d
    jge     .cpyd
    mov     al, [r13 + rcx]
    mov     [rbx + rcx], al
    inc     ecx
    jmp     .cpy
.cpyd:
    mov     byte [rbx + rcx], 0
    xor     r8d, r8d
.loop:
    xor     r9d, r9d
    mov     r10d, r15d
    sub     r10d, ebp
.il:
    test    r10d, r10d
    js      .ild
    xor     ecx, ecx
    xor     r11d, r11d
    mov     edi, 1
.cl:
    cmp     ecx, ebp
    jge     .cld
    lea     eax, [r10d + ecx]
    movsxd  rax, eax
    mov     dl, [rbx + rax]
    cmp     dl, 63
    je      .next
    movsxd  rax, ecx
    cmp     dl, [r12 + rax]
    jne     .bad
    inc     r11d
.next:
    inc     ecx
    jmp     .cl
.bad:
    xor     edi, edi
.cld:
    test    edi, edi
    jz      .ic
    test    r11d, r11d
    jz      .ic
    xor     ecx, ecx
.mk:
    cmp     ecx, ebp
    jge     .mkd
    lea     eax, [r10d + ecx]
    movsxd  rax, eax
    mov     byte [rbx + rax], 63
    inc     ecx
    jmp     .mk
.mkd:
    lea     rdx, [rel res936]
    movsxd  rax, r8d
    mov     [rdx + rax*4], r10d
    inc     r8d
    mov     r9d, 1
.ic:
    dec     r10d
    jmp     .il
.ild:
    test    r9d, r9d
    jnz     .loop
    xor     ecx, ecx
.chk:
    cmp     ecx, r15d
    jge     .chkd
    cmp     byte [rbx + rcx], 63
    jne     .fail
    inc     ecx
    jmp     .chk
.chkd:
    lea     rdx, [rel res936]
    xor     ecx, ecx
    mov     r11d, r8d
    dec     r11d
.rv:
    cmp     ecx, r11d
    jge     .rvd
    movsxd  rax, ecx
    mov     esi, [rdx + rax*4]
    movsxd  rax, r11d
    mov     edi, [rdx + rax*4]
    movsxd  rax, ecx
    mov     [rdx + rax*4], edi
    movsxd  rax, r11d
    mov     [rdx + rax*4], esi
    inc     ecx
    dec     r11d
    jmp     .rv
.rvd:
    mov     [r14], r8d
    lea     rax, [rel res936]
    jmp     .ret
.fail:
    mov     dword [r14], 0
    lea     rax, [rel res936]
    jmp     .ret
.end:
    mov     dword [r14], 0
    lea     rax, [rel res936]
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits