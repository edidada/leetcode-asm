; LeetCode 529. Minesweeper
; char **updateBoard(char **board, int boardSize, int *boardColSize,
;                    int *click, int clickSize, int *returnSize,
;                    int **returnColumnSizes)
;
; 点中地雷直接翻成 X；否则统计周围雷数，为 0 时置 B 并递归展开邻居。

default rel

section .bss
p529_board: resq 1
p529_bs:    resd 1
p529_cols:  resq 1

section .text

global updateBoard
updateBoard:
    mov     rax, [rsp + 8]
    push    rbp
    mov     rbp, rsp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     [p529_board], rdi
    mov     [p529_bs], esi
    mov     [p529_cols], rdx
    mov     [rsp + 0], r9
    mov     [rsp + 8], rax

    mov     r15d, [rcx]
    mov     ebx, [rcx + 4]
    mov     eax, r15d
    mov     rdi, [rdi + rax*8]
    cmp     byte [rdi + rbx], 'M'
    jne     .rec
    mov     byte [rdi + rbx], 'X'
    jmp     .fin
.rec:
    mov     edi, r15d
    mov     esi, ebx
    call    p529_dfs
.fin:
    mov     rax, [p529_board]
    mov     rcx, [rsp + 0]
    mov     edx, [p529_bs]
    mov     [rcx], edx
    mov     rcx, [rsp + 8]
    mov     rdx, [p529_cols]
    mov     [rcx], rdx

    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

; edi=r, esi=c
p529_dfs:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     r15d, edi
    mov     ebx, esi
    mov     r12, [p529_board]
    mov     r13d, [p529_bs]
    mov     r14, [p529_cols]

    mov     eax, r15d
    mov     rdi, [r12 + rax*8]
    cmp     byte [rdi + rbx], 'E'
    jne     .out

    xor     r8d, r8d
    mov     dword [rsp + 0], -1
.dr:
    cmp     dword [rsp + 0], 1
    jg      .cdone
    mov     dword [rsp + 4], -1
.dc:
    cmp     dword [rsp + 4], 1
    jg      .dn
    mov     r9d, [rsp + 0]
    mov     r10d, [rsp + 4]
    test    r9d, r9d
    jnz     .chk
    test    r10d, r10d
    jz      .cn
.chk:
    lea     eax, [r15 + r9]
    test    eax, eax
    js      .cn
    cmp     eax, r13d
    jge     .cn
    lea     ecx, [rbx + r10]
    test    ecx, ecx
    js      .cn
    mov     edx, [r14 + rax*4]
    cmp     ecx, edx
    jge     .cn
    mov     rdi, [r12 + rax*8]
    cmp     byte [rdi + rcx], 'M'
    jne     .cn
    inc     r8d
.cn:
    inc     dword [rsp + 4]
    jmp     .dc
.dn:
    inc     dword [rsp + 0]
    jmp     .dr
.cdone:
    mov     eax, r15d
    mov     rdi, [r12 + rax*8]
    test    r8d, r8d
    jz      .blank
    add     r8b, '0'
    mov     [rdi + rbx], r8b
    jmp     .out
.blank:
    mov     byte [rdi + rbx], 'B'
    mov     dword [rsp + 0], -1
.er:
    cmp     dword [rsp + 0], 1
    jg      .out
    mov     dword [rsp + 4], -1
.ec:
    cmp     dword [rsp + 4], 1
    jg      .en
    mov     r9d, [rsp + 0]
    mov     r10d, [rsp + 4]
    test    r9d, r9d
    jnz     .echk
    test    r10d, r10d
    jz      .ecn
.echk:
    lea     edi, [r15 + r9]
    test    edi, edi
    js      .ecn
    cmp     edi, r13d
    jge     .ecn
    lea     esi, [rbx + r10]
    test    esi, esi
    js      .ecn
    mov     eax, [r14 + rdi*4]
    cmp     esi, eax
    jge     .ecn
    call    p529_dfs
.ecn:
    inc     dword [rsp + 4]
    jmp     .ec
.en:
    inc     dword [rsp + 0]
    jmp     .er
.out:
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits