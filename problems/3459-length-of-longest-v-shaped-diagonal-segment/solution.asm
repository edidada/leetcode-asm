; LeetCode 3459. Length of Longest V-Shaped Diagonal Segment
; int lenOfVDiagonal(int **grid, int gridSize, int *gridColSize)
; A valid segment starts at 1 and then alternates 2, 0, 2, 0, ...
; Straight run lengths are computed for every cell and diagonal direction.
; bestTurn[d][r][c] additionally allows one clockwise 90-degree turn.
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

default rel

section .rodata
vd_dr:
    db 1, 1, -1, -1
vd_dc:
    db 1, -1, -1, 1

section .bss
align 4
vd_straight:
    resd 1000000
vd_turn:
    resd 1000000

section .text
global lenOfVDiagonal
lenOfVDiagonal:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 128

    mov     r12, rdi                ; grid
    mov     r13d, esi               ; rows
    mov     r14d, dword [rdx]       ; cols
    lea     r15, [rel vd_straight]
    lea     rbp, [rel vd_turn]

    ; ---- straight[d][r][c] ----
    xor     ebx, ebx                ; d
.straight_d:
    cmp     ebx, 4
    jge     .straight_done

    lea     rax, [rel vd_dr]
    movsx   rax, byte [rax + rbx]
    mov     qword [rsp], rax        ; dr
    lea     rax, [rel vd_dc]
    movsx   rax, byte [rax + rbx]
    mov     qword [rsp + 8], rax    ; dc

    mov     rax, [rsp]
    imul    rax, r14
    add     rax, [rsp + 8]
    mov     qword [rsp + 16], rax   ; delta = dr*C + dc

    mov     eax, ebx
    imul    eax, r13d
    imul    eax, r14d
    mov     qword [rsp + 24], rax   ; d * R * C

    ; starting row and step
    cmp     qword [rsp], 1
    jne     .r_forward
    lea     rax, [r13 - 1]
    mov     qword [rsp + 32], rax   ; r start
    mov     qword [rsp + 40], -1    ; r end
    mov     qword [rsp + 48], -1    ; r step
    jmp     .r_ready
.r_forward:
    mov     qword [rsp + 32], 0
    mov     qword [rsp + 40], r13
    mov     qword [rsp + 48], 1
.r_ready:

    ; starting column and step
    cmp     qword [rsp + 8], 1
    jne     .c_forward
    lea     rax, [r14 - 1]
    mov     qword [rsp + 56], rax
    mov     qword [rsp + 64], -1
    mov     qword [rsp + 72], -1
    jmp     .c_ready
.c_forward:
    mov     qword [rsp + 56], 0
    mov     qword [rsp + 64], r14
    mov     qword [rsp + 72], 1
.c_ready:

    mov     r8, [rsp + 32]
.s_row:
    cmp     r8, [rsp + 40]
    je      .s_next_d
    mov     r9, [rsp + 56]
.s_col:
    cmp     r9, [rsp + 64]
    je      .s_next_row

    mov     rax, r8
    imul    rax, r14
    add     rax, r9
    add     rax, [rsp + 24]
    mov     r10, rax                ; linear index

    mov     r11, [r12 + r8*8]
    mov     eax, dword [r11 + r9*4] ; current value

    mov     edx, 2
    cmp     eax, 2
    jne     .s_alt_ready
    xor     edx, edx                ; next expected value
.s_alt_ready:

    mov     rax, r8
    add     rax, [rsp]              ; nr
    test    rax, rax
    js      .s_one
    cmp     rax, r13
    jge     .s_one
    mov     rcx, r9
    add     rcx, [rsp + 8]          ; nc
    test    rcx, rcx
    js      .s_one
    cmp     rcx, r14
    jge     .s_one
    mov     rdi, [r12 + rax*8]
    cmp     dword [rdi + rcx*4], edx
    jne     .s_one

    mov     rax, r10
    add     rax, [rsp + 16]
    mov     eax, dword [r15 + rax*4]
    inc     eax
    jmp     .s_store
.s_one:
    mov     eax, 1
.s_store:
    mov     dword [r15 + r10*4], eax
    add     r9, [rsp + 72]
    jmp     .s_col
.s_next_row:
    add     r8, [rsp + 48]
    jmp     .s_row

.s_next_d:
    inc     ebx
    jmp     .straight_d
.straight_done:

    ; ---- turn[d][r][c] : one clockwise turn allowed ----
    xor     ebx, ebx
.turn_d:
    cmp     ebx, 4
    jge     .turn_done

    lea     rax, [rel vd_dr]
    movsx   rax, byte [rax + rbx]
    mov     qword [rsp], rax
    lea     rax, [rel vd_dc]
    movsx   rax, byte [rax + rbx]
    mov     qword [rsp + 8], rax

    mov     rax, [rsp]
    imul    rax, r14
    add     rax, [rsp + 8]
    mov     qword [rsp + 16], rax

    mov     eax, ebx
    imul    eax, r13d
    imul    eax, r14d
    mov     qword [rsp + 24], rax   ; current direction base

    ; next direction (clockwise) base
    mov     eax, ebx
    inc     eax
    and     eax, 3
    imul    eax, r13d
    imul    eax, r14d
    mov     qword [rsp + 88], rax

    cmp     qword [rsp], 1
    jne     .tr_forward
    lea     rax, [r13 - 1]
    mov     qword [rsp + 32], rax
    mov     qword [rsp + 40], -1
    mov     qword [rsp + 48], -1
    jmp     .tr_ready
.tr_forward:
    mov     qword [rsp + 32], 0
    mov     qword [rsp + 40], r13
    mov     qword [rsp + 48], 1
.tr_ready:

    cmp     qword [rsp + 8], 1
    jne     .tc_forward
    lea     rax, [r14 - 1]
    mov     qword [rsp + 56], rax
    mov     qword [rsp + 64], -1
    mov     qword [rsp + 72], -1
    jmp     .tc_ready
.tc_forward:
    mov     qword [rsp + 56], 0
    mov     qword [rsp + 64], r14
    mov     qword [rsp + 72], 1
.tc_ready:

    mov     r8, [rsp + 32]
.t_row:
    cmp     r8, [rsp + 40]
    je      .t_next_d
    mov     r9, [rsp + 56]
.t_col:
    cmp     r9, [rsp + 64]
    je      .t_next_row

    mov     rax, r8
    imul    rax, r14
    add     rax, r9
    add     rax, [rsp + 24]
    mov     r10, rax                ; current direction index

    mov     r11, [r12 + r8*8]
    mov     eax, dword [r11 + r9*4]

    mov     ecx, 2
    cmp     eax, 2
    jne     .t_alt_ready
    xor     ecx, ecx
.t_alt_ready:

    ; best = straight[next direction][r][c]
    mov     rax, r8
    imul    rax, r14
    add     rax, r9
    add     rax, [rsp + 88]
    mov     edx, dword [r15 + rax*4]

    ; if the next cell continues the alternating sequence, a turn is possible
    mov     rax, r8
    add     rax, [rsp]
    test    rax, rax
    js      .t_store
    cmp     rax, r13
    jge     .t_store
    mov     rdi, r9
    add     rdi, [rsp + 8]
    test    rdi, rdi
    js      .t_store
    cmp     rdi, r14
    jge     .t_store
    mov     rsi, [r12 + rax*8]
    cmp     dword [rsi + rdi*4], ecx
    jne     .t_store

    mov     rax, r10
    add     rax, [rsp + 16]
    mov     eax, dword [rbp + rax*4]
    inc     eax
    cmp     eax, edx
    cmovg   edx, eax

.t_store:
    mov     dword [rbp + r10*4], edx
    add     r9, [rsp + 72]
    jmp     .t_col
.t_next_row:
    add     r8, [rsp + 48]
    jmp     .t_row
.t_next_d:
    inc     ebx
    jmp     .turn_d
.turn_done:

    ; ---- maximum over all cells that contain 1 ----
    mov     dword [rsp + 96], 0
    xor     r8d, r8d
.ans_row:
    cmp     r8, r13
    jge     .ans_done
    xor     r9d, r9d
.ans_col:
    cmp     r9, r14
    jge     .ans_next_row
    mov     rax, [r12 + r8*8]
    cmp     dword [rax + r9*4], 1
    jne     .ans_next_col

    xor     ebx, ebx
.ans_d:
    cmp     ebx, 4
    jge     .ans_next_col
    mov     eax, ebx
    imul    eax, r13d
    imul    eax, r14d
    mov     r10, r8
    imul    r10, r14
    add     r10, r9
    add     r10, rax

    mov     eax, dword [r15 + r10*4]
    cmp     eax, dword [rsp + 96]
    jle     .ans_skip1
    mov     dword [rsp + 96], eax
.ans_skip1:
    mov     eax, dword [rbp + r10*4]
    cmp     eax, dword [rsp + 96]
    jle     .ans_skip2
    mov     dword [rsp + 96], eax
.ans_skip2:
    inc     ebx
    jmp     .ans_d

.ans_next_col:
    inc     r9d
    jmp     .ans_col
.ans_next_row:
    inc     r8d
    jmp     .ans_row
.ans_done:
    mov     eax, dword [rsp + 96]

    add     rsp, 128
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
