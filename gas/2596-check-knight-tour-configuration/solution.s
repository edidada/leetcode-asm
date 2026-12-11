# LeetCode 2596. Check Knight Tour Configuration
# bool checkValidGrid(int **grid, int gridSize, int *gridColSize)
# 记录每个数字所在的行列，然后按 0,1,2,... 的顺序检查相邻数字是否为马步。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

    .text
    .globl  checkValidGrid
    .type   checkValidGrid, @function
checkValidGrid:
    pushq   %r12
    pushq   %r13
    pushq   %r14
    leaq    kg_row(%rip), %r12
    leaq    kg_col(%rip), %r13
    movl    %esi, %r14d
    imull   %esi, %r14d             # total = n * n

    xorl    %r8d, %r8d              # row
.Lkg_scan_row:
    cmpl    %esi, %r8d
    jge     .Lkg_scanned
    movq    (%rdi,%r8,8), %rax      # grid[row]
    xorl    %r9d, %r9d              # col
.Lkg_scan_col:
    cmpl    %esi, %r9d
    jge     .Lkg_next_row
    movl    (%rax,%r9,4), %r10d     # value
    movl    %r8d, (%r12,%r10,4)
    movl    %r9d, (%r13,%r10,4)
    incl    %r9d
    jmp     .Lkg_scan_col
.Lkg_next_row:
    incl    %r8d
    jmp     .Lkg_scan_row

.Lkg_scanned:
    cmpl    $0, (%r12)
    jne     .Lkg_bad
    cmpl    $0, (%r13)
    jne     .Lkg_bad

    movl    $1, %ecx                # 从数字 1 开始检查
.Lkg_check:
    cmpl    %r14d, %ecx
    jge     .Lkg_good
    movl    (%r12,%rcx,4), %eax
    movl    -4(%r12,%rcx,4), %edx
    subl    %edx, %eax
    movl    %eax, %edx
    sarl    $31, %edx
    xorl    %edx, %eax
    subl    %edx, %eax              # |drow|
    movl    %eax, %r9d

    movl    (%r13,%rcx,4), %eax
    movl    -4(%r13,%rcx,4), %edx
    subl    %edx, %eax
    movl    %eax, %edx
    sarl    $31, %edx
    xorl    %edx, %eax
    subl    %edx, %eax              # |dcol|

    cmpl    $1, %r9d
    jne     .Lkg_try_two
    cmpl    $2, %eax
    je      .Lkg_next
.Lkg_try_two:
    cmpl    $2, %r9d
    jne     .Lkg_bad
    cmpl    $1, %eax
    jne     .Lkg_bad
.Lkg_next:
    incl    %ecx
    jmp     .Lkg_check

.Lkg_good:
    movl    $1, %eax
    jmp     .Lkg_done
.Lkg_bad:
    xorl    %eax, %eax
.Lkg_done:
    popq    %r14
    popq    %r13
    popq    %r12
    ret
    .size   checkValidGrid, .-checkValidGrid

    .bss
    .align  4
kg_row:
    .zero   16384
kg_col:
    .zero   16384

    .section .note.GNU-stack,"",@progbits