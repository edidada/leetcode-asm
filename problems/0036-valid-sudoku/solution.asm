; LeetCode 36. Valid Sudoku
; int isValidSudoku(char **board, int boardSize, int *boardColSize)
;
; 行、列、9 个 3x3 宫各用一个 9 位掩码（每格 1 dword），遍历 81 格：
; 非 '.' 时把 1 << (digit-1) 分别写进行/列/宫掩码，已存在则立即返回 0。
; 掩码放在栈上，每次调用清零。
;
; System V AMD64 ABI: rdi = board, esi = boardSize, rdx = boardColSize

default rel

section .text

global isValidSudoku
isValidSudoku:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 112

    mov     r12, rdi                ; board
    mov     rdi, rsp                ; rows / cols / box 共 27 个 dword
    xor     eax, eax
    mov     ecx, 27
    rep stosd

    xor     r13d, r13d              ; r
.row:
    cmp     r13d, 9
    jge     .valid
    xor     r14d, r14d              ; c
.col:
    cmp     r14d, 9
    jge     .row_next

    mov     rax, qword [r12 + r13*8]
    movsxd  rcx, r14d
    movzx   edx, byte [rax + rcx]
    cmp     dl, '.'
    je      .next_cell
    sub     edx, '1'
    mov     ecx, edx
    mov     r15d, 1
    shl     r15d, cl

    lea     rax, [rsp + r13*4]
    test    dword [rax], r15d
    jnz     .invalid
    or      dword [rax], r15d

    lea     rax, [rsp + 36 + r14*4]
    test    dword [rax], r15d
    jnz     .invalid
    or      dword [rax], r15d

    mov     eax, r13d               ; box = (r/3)*3 + c/3
    xor     edx, edx
    mov     ecx, 3
    div     ecx
    imul    eax, eax, 3
    mov     ebx, eax
    mov     eax, r14d
    xor     edx, edx
    div     ecx
    add     ebx, eax

    lea     rax, [rsp + 72 + rbx*4]
    test    dword [rax], r15d
    jnz     .invalid
    or      dword [rax], r15d
.next_cell:
    inc     r14d
    jmp     .col
.row_next:
    inc     r13d
    jmp     .row
.valid:
    mov     eax, 1
    jmp     .ret
.invalid:
    xor     eax, eax
.ret:
    add     rsp, 112
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
