; LeetCode 1541. Minimum Insertions to Balance a Parentheses String
; int minInsertions(char* s)
;
; 每个 '(' 需要两个 ')'。扫描时统计未配对的 '(' 与已插入次数。

section .text
global minInsertions
minInsertions:
    push    rbx
    push    r12
    push    r13

    mov     rbx, rdi
    xor     r12d, r12d               ; 未配对的 '('
    xor     r13d, r13d               ; 需要插入的次数
    xor     ecx, ecx                 ; i
.l:
    movsxd  rax, ecx
    movzx   eax, byte [rbx + rax]
    test    eax, eax
    jz      .dn
    cmp     eax, '('
    jne     .close
    inc     r12d
    inc     ecx
    jmp     .l
.close:
    movsxd  rax, ecx
    cmp     byte [rbx + rax + 1], ')'
    jne     .single
    test    r12d, r12d
    jz      .needopen
    dec     r12d
    add     ecx, 2
    jmp     .l
.needopen:
    inc     r13d
    add     ecx, 2
    jmp     .l
.single:
    ; 单个 ')'：补一个 ')'，组成一对
    inc     r13d
    test    r12d, r12d
    jz      .needopen2
    dec     r12d
    inc     ecx
    jmp     .l
.needopen2:
    inc     r13d
    inc     ecx
    jmp     .l
.dn:
    mov     eax, r12d
    add     eax, eax
    add     eax, r13d
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
