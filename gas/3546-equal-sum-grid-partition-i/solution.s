# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3546. Equal Sum Grid Partition I
    # bool canPartitionGrid(int **grid, int gridSize, int *gridColSize)
    # 总和为奇数时不可能。枚举水平/竖直切线，判断一侧之和是否为总和的一半。
    #
    # System V AMD64 ABI:
    #   rdi = grid, esi = gridSize, rdx = gridColSize
    .text
    .globl canPartitionGrid
canPartitionGrid:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # grid
    movl %esi, %r13d  # m
    movq %rdx, %r14  # colSize
    movl (%r14), %r15d  # n
    # 总和
    xorq %r8, %r8
    xorl %ecx, %ecx
.LcanPartitionGridsum_row:
    cmpl %r13d, %ecx
    jge .LcanPartitionGridsum_done
    movslq %ecx, %rax
    movq (%r12,%rax,8), %r9
    xorl %edx, %edx
.LcanPartitionGridsum_col:
    cmpl %r15d, %edx
    jge .LcanPartitionGridsum_next
    movslq %edx, %r10
    movslq (%r9,%r10,4), %r11
    addq %r11, %r8
    incl %edx
    jmp .LcanPartitionGridsum_col
.LcanPartitionGridsum_next:
    incl %ecx
    jmp .LcanPartitionGridsum_row
.LcanPartitionGridsum_done:
    testq $1, %r8
    jnz .LcanPartitionGridfalse
    # 水平切割
    xorq %r9, %r9  # pre
    xorl %ecx, %ecx
.LcanPartitionGridh_row:
    cmpl %r13d, %ecx
    jge .LcanPartitionGridv_start
    movslq %ecx, %rax
    movq (%r12,%rax,8), %r10
    xorl %edx, %edx
.LcanPartitionGridh_sum:
    cmpl %r15d, %edx
    jge .LcanPartitionGridh_check
    movslq %edx, %r11
    movslq (%r10,%r11,4), %r11
    addq %r11, %r9
    incl %edx
    jmp .LcanPartitionGridh_sum
.LcanPartitionGridh_check:
    leaq (%r9,%r9,1), %r11
    cmpq %r8, %r11
    jne .LcanPartitionGridh_next
    leal 1(%rcx), %eax
    cmpl %r13d, %eax
    jge .LcanPartitionGridh_next
    movl $1, %eax
    jmp .LcanPartitionGridret
.LcanPartitionGridh_next:
    incl %ecx
    jmp .LcanPartitionGridh_row
    # 竖直切割
.LcanPartitionGridv_start:
    xorq %r9, %r9
    xorl %ecx, %ecx
.LcanPartitionGridv_col:
    cmpl %r15d, %ecx
    jge .LcanPartitionGridfalse
    xorl %edx, %edx
.LcanPartitionGridv_sum:
    cmpl %r13d, %edx
    jge .LcanPartitionGridv_check
    movslq %edx, %rax
    movq (%r12,%rax,8), %r10
    movslq %ecx, %r11
    movslq (%r10,%r11,4), %r11
    addq %r11, %r9
    incl %edx
    jmp .LcanPartitionGridv_sum
.LcanPartitionGridv_check:
    leaq (%r9,%r9,1), %r11
    cmpq %r8, %r11
    jne .LcanPartitionGridv_next
    leal 1(%rcx), %eax
    cmpl %r15d, %eax
    jge .LcanPartitionGridv_next
    movl $1, %eax
    jmp .LcanPartitionGridret
.LcanPartitionGridv_next:
    incl %ecx
    jmp .LcanPartitionGridv_col
.LcanPartitionGridfalse:
    xorl %eax, %eax
.LcanPartitionGridret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

