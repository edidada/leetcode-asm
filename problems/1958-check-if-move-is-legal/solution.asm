; LeetCode 1958. Check if Move is Legal
; bool checkMove(char **board, int boardSize, int *boardColSize,
;                int rMove, int cMove, char color)
; 从落子点出发沿 8 个方向扫描：该方向相邻格必须是对方棋子，继续前进
; 直到遇到空格（该方向失败）或己方棋子（该方向合法）。
;
; System V AMD64 ABI:
;   rdi = board, esi = boardSize, rdx = boardColSize,
;   ecx = rMove, r8d = cMove, r9b = color

default rel

section .text
global checkMove
checkMove:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; board
    mov     r12d, esi               ; rows
    mov     r13d, dword [rdx]       ; cols
    mov     r14d, ecx               ; rMove
    mov     r15d, r8d               ; cMove
    movzx   ebp, r9b                ; color
    lea     rdi, [rel cm_dr]        ; 方向行偏移表
    lea     r11, [rel cm_dc]        ; 方向列偏移表

    xor     r10d, r10d              ; 方向 d
.dir:
    cmp     r10d, 8
    jge     .no

    movsx   eax, byte [rdi + r10]
    add     eax, r14d               ; r
    movsx   ecx, byte [r11 + r10]
    add     ecx, r15d               ; c

    test    eax, eax
    js      .next
    cmp     eax, r12d
    jge     .next
    test    ecx, ecx
    js      .next
    cmp     ecx, r13d
    jge     .next

    mov     rdx, qword [rbx + rax*8]
    movzx   edx, byte [rdx + rcx]
    cmp     dl, '.'
    je      .next
    cmp     dl, bpl
    je      .next                   ; 相邻格必须是对方棋子

.walk:
    movsx   esi, byte [rdi + r10]
    add     eax, esi
    movsx   esi, byte [r11 + r10]
    add     ecx, esi

    test    eax, eax
    js      .next
    cmp     eax, r12d
    jge     .next
    test    ecx, ecx
    js      .next
    cmp     ecx, r13d
    jge     .next

    mov     rdx, qword [rbx + rax*8]
    movzx   edx, byte [rdx + rcx]
    cmp     dl, bpl
    je      .yes
    cmp     dl, '.'
    je      .next
    jmp     .walk

.next:
    inc     r10d
    jmp     .dir

.yes:
    mov     eax, 1
    jmp     .done
.no:
    xor     eax, eax
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .rodata
cm_dr: db -1, -1, -1, 0, 0, 1, 1, 1
cm_dc: db -1, 0, 1, -1, 1, -1, 0, 1

section .note.GNU-stack noalloc noexec nowrite progbits
