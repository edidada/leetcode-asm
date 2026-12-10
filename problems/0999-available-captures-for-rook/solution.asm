; LeetCode 999. Available Captures for Rook
; int numRookCaptures(char **board, int boardSize, int *boardColSize)
; 找到白车后沿上下左右四个方向前进，遇到第一个棋子：是黑兵就计一，是主教或其他就停。
;
; System V AMD64 ABI: rdi = board, esi = boardSize, rdx = boardColSize

default rel

section .text
global numRookCaptures
numRookCaptures:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; board
    xor     r13d, r13d              ; 车所在行
    xor     r14d, r14d              ; 车所在列
.find:
    cmp     r13d, 8
    jge     .scan
    movsxd  rax, r13d
    mov     rbx, [r12 + rax*8]
    xor     ecx, ecx
.findcol:
    cmp     ecx, 8
    jge     .findnext
    cmp     byte [rbx + rcx], 'R'
    je      .found
    inc     ecx
    jmp     .findcol
.findnext:
    inc     r13d
    jmp     .find
.found:
    mov     r14d, ecx

.scan:
    xor     r15d, r15d              ; 计数
    ; 向上
    mov     ebp, r13d
    dec     ebp
.up:
    test    ebp, ebp
    js      .downinit
    movsxd  rax, ebp
    mov     rbx, [r12 + rax*8]
    movzx   eax, byte [rbx + r14]
    cmp     eax, '.'
    je      .upnext
    cmp     eax, 'p'
    jne     .downinit
    inc     r15d
    jmp     .downinit
.upnext:
    dec     ebp
    jmp     .up
.downinit:
    mov     ebp, r13d
    inc     ebp
.down:
    cmp     ebp, 8
    jge     .leftinit
    movsxd  rax, ebp
    mov     rbx, [r12 + rax*8]
    movzx   eax, byte [rbx + r14]
    cmp     eax, '.'
    je      .downnext
    cmp     eax, 'p'
    jne     .leftinit
    inc     r15d
    jmp     .leftinit
.downnext:
    inc     ebp
    jmp     .down
.leftinit:
    movsxd  rax, r13d
    mov     rbx, [r12 + rax*8]
    mov     ebp, r14d
    dec     ebp
.left:
    test    ebp, ebp
    js      .rightinit
    movzx   eax, byte [rbx + rbp]
    cmp     eax, '.'
    je      .leftnext
    cmp     eax, 'p'
    jne     .rightinit
    inc     r15d
    jmp     .rightinit
.leftnext:
    dec     ebp
    jmp     .left
.rightinit:
    mov     ebp, r14d
    inc     ebp
.right:
    cmp     ebp, 8
    jge     .done
    movzx   eax, byte [rbx + rbp]
    cmp     eax, '.'
    je      .rightnext
    cmp     eax, 'p'
    jne     .done
    inc     r15d
    jmp     .done
.rightnext:
    inc     ebp
    jmp     .right
.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits