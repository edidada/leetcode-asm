# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3239. Minimum Number of Flips to Make Binary Grid Palindromic I
    # int minFlips(int **grid, int gridSize, int *gridColSize)
    # 目标要么让每一行回文，要么让每一列回文，取两种方案的较小值。
    # 每一对不相同的格子需要一次翻转。
    #
    # System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize
    .text
    .globl minFlips
minFlips:
    pushq %rbx
    movl (%rdx), %r8d  # n = columns
    movl %esi, %r9d  # m = rows
    # 行方向
    xorl %r10d, %r10d  # row flips
    xorl %ecx, %ecx  # i
.LminFlipsrow_loop:
    cmpl %r9d, %ecx
    jge .LminFlipsrow_done
    movq (%rdi,%rcx,8), %rax
    movl %r8d, %edx
    decl %edx  # right = n - 1
    xorl %r11d, %r11d  # j
.LminFlipsrow_j:
    cmpl %edx, %r11d
    jge .LminFlipsrow_next
    movl (%rax,%r11,4), %esi
    cmpl (%rax,%rdx,4), %esi
    je .LminFlipsrow_eq
    incl %r10d
.LminFlipsrow_eq:
    incl %r11d
    decl %edx
    jmp .LminFlipsrow_j
.LminFlipsrow_next:
    incl %ecx
    jmp .LminFlipsrow_loop
.LminFlipsrow_done:
    # 列方向
    xorl %r11d, %r11d  # col flips
    xorl %edx, %edx  # j
.LminFlipscol_loop:
    cmpl %r8d, %edx
    jge .LminFlipscol_done
    xorl %ecx, %ecx  # i
    movl %r9d, %eax
    decl %eax  # bottom = m - 1 - i
.LminFlipscol_i:
    cmpl %eax, %ecx
    jge .LminFlipscol_next
    movq (%rdi,%rcx,8), %rsi
    movq (%rdi,%rax,8), %rbx
    movl (%rsi,%rdx,4), %esi
    cmpl (%rbx,%rdx,4), %esi
    je .LminFlipscol_eq
    incl %r11d
.LminFlipscol_eq:
    incl %ecx
    decl %eax
    jmp .LminFlipscol_i
.LminFlipscol_next:
    incl %edx
    jmp .LminFlipscol_loop
.LminFlipscol_done:
    movl %r10d, %eax
    cmpl %r11d, %eax
    jle .LminFlipsret
    movl %r11d, %eax
.LminFlipsret:
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

