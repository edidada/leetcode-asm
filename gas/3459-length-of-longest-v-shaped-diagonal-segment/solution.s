# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3459. Length of Longest V-Shaped Diagonal Segment
    # int lenOfVDiagonal(int **grid, int gridSize, int *gridColSize)
    # A valid segment starts at 1 and then alternates 2, 0, 2, 0, ...
    # Straight run lengths are computed for every cell and diagonal direction.
    # bestTurn[d][r][c] additionally allows one clockwise 90-degree turn.
    #
    # System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize
    .section .rodata
vd_dr:
    .byte 1, 1, -1, -1
vd_dc:
    .byte 1, -1, -1, 1
    .bss
    .balign 4
vd_straight:
    .zero 1000000 * 4
vd_turn:
    .zero 1000000 * 4
    .text
    .globl lenOfVDiagonal
lenOfVDiagonal:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $128, %rsp
    movq %rdi, %r12  # grid
    movl %esi, %r13d  # rows
    movl (%rdx), %r14d  # cols
    leaq vd_straight(%rip), %r15
    leaq vd_turn(%rip), %rbp
    # ---- straight[d][r][c] ----
    xorl %ebx, %ebx  # d
.LlenOfVDiagonalstraight_d:
    cmpl $4, %ebx
    jge .LlenOfVDiagonalstraight_done
    leaq vd_dr(%rip), %rax
    movsbq (%rax,%rbx,1), %rax
    movq %rax, (%rsp)  # dr
    leaq vd_dc(%rip), %rax
    movsbq (%rax,%rbx,1), %rax
    movq %rax, 8(%rsp)  # dc
    movq (%rsp), %rax
    imulq %r14, %rax
    addq 8(%rsp), %rax
    movq %rax, 16(%rsp)  # delta = dr*C + dc
    movl %ebx, %eax
    imull %r13d, %eax
    imull %r14d, %eax
    movq %rax, 24(%rsp)  # d * R * C
    # starting row and step
    cmpq $1, (%rsp)
    jne .LlenOfVDiagonalr_forward
    leaq -1(%r13), %rax
    movq %rax, 32(%rsp)  # r start
    movq $-1, 40(%rsp)  # r end
    movq $-1, 48(%rsp)  # r step
    jmp .LlenOfVDiagonalr_ready
.LlenOfVDiagonalr_forward:
    movq $0, 32(%rsp)
    movq %r13, 40(%rsp)
    movq $1, 48(%rsp)
.LlenOfVDiagonalr_ready:
    # starting column and step
    cmpq $1, 8(%rsp)
    jne .LlenOfVDiagonalc_forward
    leaq -1(%r14), %rax
    movq %rax, 56(%rsp)
    movq $-1, 64(%rsp)
    movq $-1, 72(%rsp)
    jmp .LlenOfVDiagonalc_ready
.LlenOfVDiagonalc_forward:
    movq $0, 56(%rsp)
    movq %r14, 64(%rsp)
    movq $1, 72(%rsp)
.LlenOfVDiagonalc_ready:
    movq 32(%rsp), %r8
.LlenOfVDiagonals_row:
    cmpq 40(%rsp), %r8
    je .LlenOfVDiagonals_next_d
    movq 56(%rsp), %r9
.LlenOfVDiagonals_col:
    cmpq 64(%rsp), %r9
    je .LlenOfVDiagonals_next_row
    movq %r8, %rax
    imulq %r14, %rax
    addq %r9, %rax
    addq 24(%rsp), %rax
    movq %rax, %r10  # linear index
    movq (%r12,%r8,8), %r11
    movl (%r11,%r9,4), %eax  # current value
    movl $2, %edx
    cmpl $2, %eax
    jne .LlenOfVDiagonals_alt_ready
    xorl %edx, %edx  # next expected value
.LlenOfVDiagonals_alt_ready:
    movq %r8, %rax
    addq (%rsp), %rax  # nr
    testq %rax, %rax
    js .LlenOfVDiagonals_one
    cmpq %r13, %rax
    jge .LlenOfVDiagonals_one
    movq %r9, %rcx
    addq 8(%rsp), %rcx  # nc
    testq %rcx, %rcx
    js .LlenOfVDiagonals_one
    cmpq %r14, %rcx
    jge .LlenOfVDiagonals_one
    movq (%r12,%rax,8), %rdi
    cmpl %edx, (%rdi,%rcx,4)
    jne .LlenOfVDiagonals_one
    movq %r10, %rax
    addq 16(%rsp), %rax
    movl (%r15,%rax,4), %eax
    incl %eax
    jmp .LlenOfVDiagonals_store
.LlenOfVDiagonals_one:
    movl $1, %eax
.LlenOfVDiagonals_store:
    movl %eax, (%r15,%r10,4)
    addq 72(%rsp), %r9
    jmp .LlenOfVDiagonals_col
.LlenOfVDiagonals_next_row:
    addq 48(%rsp), %r8
    jmp .LlenOfVDiagonals_row
.LlenOfVDiagonals_next_d:
    incl %ebx
    jmp .LlenOfVDiagonalstraight_d
.LlenOfVDiagonalstraight_done:
    # ---- turn[d][r][c] : one clockwise turn allowed ----
    xorl %ebx, %ebx
.LlenOfVDiagonalturn_d:
    cmpl $4, %ebx
    jge .LlenOfVDiagonalturn_done
    leaq vd_dr(%rip), %rax
    movsbq (%rax,%rbx,1), %rax
    movq %rax, (%rsp)
    leaq vd_dc(%rip), %rax
    movsbq (%rax,%rbx,1), %rax
    movq %rax, 8(%rsp)
    movq (%rsp), %rax
    imulq %r14, %rax
    addq 8(%rsp), %rax
    movq %rax, 16(%rsp)
    movl %ebx, %eax
    imull %r13d, %eax
    imull %r14d, %eax
    movq %rax, 24(%rsp)  # current direction base
    # next direction (clockwise) base
    movl %ebx, %eax
    incl %eax
    andl $3, %eax
    imull %r13d, %eax
    imull %r14d, %eax
    movq %rax, 88(%rsp)
    cmpq $1, (%rsp)
    jne .LlenOfVDiagonaltr_forward
    leaq -1(%r13), %rax
    movq %rax, 32(%rsp)
    movq $-1, 40(%rsp)
    movq $-1, 48(%rsp)
    jmp .LlenOfVDiagonaltr_ready
.LlenOfVDiagonaltr_forward:
    movq $0, 32(%rsp)
    movq %r13, 40(%rsp)
    movq $1, 48(%rsp)
.LlenOfVDiagonaltr_ready:
    cmpq $1, 8(%rsp)
    jne .LlenOfVDiagonaltc_forward
    leaq -1(%r14), %rax
    movq %rax, 56(%rsp)
    movq $-1, 64(%rsp)
    movq $-1, 72(%rsp)
    jmp .LlenOfVDiagonaltc_ready
.LlenOfVDiagonaltc_forward:
    movq $0, 56(%rsp)
    movq %r14, 64(%rsp)
    movq $1, 72(%rsp)
.LlenOfVDiagonaltc_ready:
    movq 32(%rsp), %r8
.LlenOfVDiagonalt_row:
    cmpq 40(%rsp), %r8
    je .LlenOfVDiagonalt_next_d
    movq 56(%rsp), %r9
.LlenOfVDiagonalt_col:
    cmpq 64(%rsp), %r9
    je .LlenOfVDiagonalt_next_row
    movq %r8, %rax
    imulq %r14, %rax
    addq %r9, %rax
    addq 24(%rsp), %rax
    movq %rax, %r10  # current direction index
    movq (%r12,%r8,8), %r11
    movl (%r11,%r9,4), %eax
    movl $2, %ecx
    cmpl $2, %eax
    jne .LlenOfVDiagonalt_alt_ready
    xorl %ecx, %ecx
.LlenOfVDiagonalt_alt_ready:
    # best = straight[next direction][r][c]
    movq %r8, %rax
    imulq %r14, %rax
    addq %r9, %rax
    addq 88(%rsp), %rax
    movl (%r15,%rax,4), %edx
    # if the next cell continues the alternating sequence, a turn is possible
    movq %r8, %rax
    addq (%rsp), %rax
    testq %rax, %rax
    js .LlenOfVDiagonalt_store
    cmpq %r13, %rax
    jge .LlenOfVDiagonalt_store
    movq %r9, %rdi
    addq 8(%rsp), %rdi
    testq %rdi, %rdi
    js .LlenOfVDiagonalt_store
    cmpq %r14, %rdi
    jge .LlenOfVDiagonalt_store
    movq (%r12,%rax,8), %rsi
    cmpl %ecx, (%rsi,%rdi,4)
    jne .LlenOfVDiagonalt_store
    movq %r10, %rax
    addq 16(%rsp), %rax
    movl (%rbp,%rax,4), %eax
    incl %eax
    cmpl %edx, %eax
    cmovgl %eax, %edx
.LlenOfVDiagonalt_store:
    movl %edx, (%rbp,%r10,4)
    addq 72(%rsp), %r9
    jmp .LlenOfVDiagonalt_col
.LlenOfVDiagonalt_next_row:
    addq 48(%rsp), %r8
    jmp .LlenOfVDiagonalt_row
.LlenOfVDiagonalt_next_d:
    incl %ebx
    jmp .LlenOfVDiagonalturn_d
.LlenOfVDiagonalturn_done:
    # ---- maximum over all cells that contain 1 ----
    movl $0, 96(%rsp)
    xorl %r8d, %r8d
.LlenOfVDiagonalans_row:
    cmpq %r13, %r8
    jge .LlenOfVDiagonalans_done
    xorl %r9d, %r9d
.LlenOfVDiagonalans_col:
    cmpq %r14, %r9
    jge .LlenOfVDiagonalans_next_row
    movq (%r12,%r8,8), %rax
    cmpl $1, (%rax,%r9,4)
    jne .LlenOfVDiagonalans_next_col
    xorl %ebx, %ebx
.LlenOfVDiagonalans_d:
    cmpl $4, %ebx
    jge .LlenOfVDiagonalans_next_col
    movl %ebx, %eax
    imull %r13d, %eax
    imull %r14d, %eax
    movq %r8, %r10
    imulq %r14, %r10
    addq %r9, %r10
    addq %rax, %r10
    movl (%r15,%r10,4), %eax
    cmpl 96(%rsp), %eax
    jle .LlenOfVDiagonalans_skip1
    movl %eax, 96(%rsp)
.LlenOfVDiagonalans_skip1:
    movl (%rbp,%r10,4), %eax
    cmpl 96(%rsp), %eax
    jle .LlenOfVDiagonalans_skip2
    movl %eax, 96(%rsp)
.LlenOfVDiagonalans_skip2:
    incl %ebx
    jmp .LlenOfVDiagonalans_d
.LlenOfVDiagonalans_next_col:
    incl %r9d
    jmp .LlenOfVDiagonalans_col
.LlenOfVDiagonalans_next_row:
    incl %r8d
    jmp .LlenOfVDiagonalans_row
.LlenOfVDiagonalans_done:
    movl 96(%rsp), %eax
    addq $128, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

