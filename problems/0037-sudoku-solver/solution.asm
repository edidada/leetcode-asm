; LeetCode 37. Sudoku Solver
; void solveSudoku(char **board, int boardSize, int *boardColSize)
;
; 先把所有空格坐标收集到 .bss，再回溯：每次填一个格子，尝试 '1'..'9'，
; 用行/列/宫三个方向上的一次扫描判断冲突，填完所有空格即成功。
;
; System V AMD64 ABI: rdi = board, esi = boardSize, rdx = boardColSize

default rel

section .bss
align 8
sd_board: resq 1
sd_er:    resb 81
sd_ec:    resb 81
sd_m:     resd 1

section .text

; sd_ok(edi = r, esi = c, edx = 字符值) -> eax = 1/0
sd_ok:
    push    rbx
    mov     ebx, edx                ; 待填字符（div 会破坏 edx）
    mov     r8, [rel sd_board]
    movsxd  rax, edi
    mov     r9, [r8 + rax*8]        ; row r
    xor     ecx, ecx
.row:
    cmp     ecx, 9
    jge     .col_begin
    movsxd  rax, ecx
    cmp     bl, [r9 + rax]
    je      .bad
    inc     ecx
    jmp     .row
.col_begin:
    xor     ecx, ecx
.col:
    cmp     ecx, 9
    jge     .box_begin
    mov     r9, [r8 + rcx*8]
    movsxd  rax, esi
    cmp     bl, [r9 + rax]
    je      .bad
    inc     ecx
    jmp     .col
.box_begin:
    mov     eax, edi
    mov     ecx, 3
    xor     edx, edx
    div     ecx
    imul    eax, eax, 3             ; br
    mov     r10d, eax
    mov     eax, esi
    xor     edx, edx
    div     ecx
    imul    eax, eax, 3             ; bc
    mov     r11d, eax
    mov     edi, r10d
    mov     r10d, 3
.brow:
    test    r10d, r10d
    jz      .good
    movsxd  rax, edi
    mov     r9, [r8 + rax*8]
    mov     esi, r11d
    mov     ecx, 3
.bcol:
    test    ecx, ecx
    jz      .bnext
    movsxd  rax, esi
    cmp     bl, [r9 + rax]
    je      .bad
    inc     esi
    dec     ecx
    jmp     .bcol
.bnext:
    inc     edi
    dec     r10d
    jmp     .brow
.good:
    mov     eax, 1
    pop     rbx
    ret
.bad:
    xor     eax, eax
    pop     rbx
    ret

; sd_rec(edi = idx) -> eax = 1/0
sd_rec:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi
    cmp     r12d, [rel sd_m]
    jge     .success

    lea     rax, [rel sd_er]
    movsxd  rcx, r12d
    movzx   r13d, byte [rax + rcx]  ; r
    lea     rax, [rel sd_ec]
    movzx   r14d, byte [rax + rcx]  ; c
    mov     r15d, 49                ; '1'
.try:
    cmp     r15d, 57
    jg      .fail
    mov     edi, r13d
    mov     esi, r14d
    mov     edx, r15d
    call    sd_ok
    test    eax, eax
    jz      .next
    mov     r8, [rel sd_board]
    movsxd  rax, r13d
    mov     r9, [r8 + rax*8]
    movsxd  rax, r14d
    mov     [r9 + rax], r15b
    mov     edi, r12d
    inc     edi
    call    sd_rec
    test    eax, eax
    jnz     .success
    mov     r8, [rel sd_board]
    movsxd  rax, r13d
    mov     r9, [r8 + rax*8]
    movsxd  rax, r14d
    mov     byte [r9 + rax], 46     ; '.'
.next:
    inc     r15d
    jmp     .try
.fail:
    xor     eax, eax
    jmp     .ret
.success:
    mov     eax, 1
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global solveSudoku
solveSudoku:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     [rel sd_board], rdi
    mov     dword [rel sd_m], 0

    xor     r12d, r12d              ; r
.row:
    cmp     r12d, 9
    jge     .go
    movsxd  rax, r12d
    mov     r13, [rdi + rax*8]
    xor     r14d, r14d              ; c
.col:
    cmp     r14d, 9
    jge     .row_next
    movsxd  rax, r14d
    cmp     byte [r13 + rax], 46
    jne     .col_next
    mov     eax, [rel sd_m]
    movsxd  rcx, eax
    lea     rdx, [rel sd_er]
    mov     [rdx + rcx], r12b
    lea     rdx, [rel sd_ec]
    mov     [rdx + rcx], r14b
    inc     eax
    mov     [rel sd_m], eax
.col_next:
    inc     r14d
    jmp     .col
.row_next:
    inc     r12d
    jmp     .row

.go:
    xor     edi, edi
    call    sd_rec

    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
