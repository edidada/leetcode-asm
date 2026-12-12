# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3898. Find the Degree of Each Vertex
    # int *findDegrees(int **matrix, int matrixSize, int *matrixColSize, int *returnSize)
    # 无向图邻接矩阵：每个顶点的度就是该行 1 的个数。
    #
    # System V AMD64 ABI: rdi = matrix, esi = matrixSize, rdx = matrixColSize, rcx = returnSize
    .bss
    .balign 8
dg_out:
    .zero 100005 * 4
    .text
    .globl findDegrees
findDegrees:
    leaq dg_out(%rip), %r8
    xorl %r9d, %r9d  # 顶点
.LfindDegreesrow:
    cmpl %esi, %r9d
    jge .LfindDegreesdone
    movslq %r9d, %rax
    movq (%rdi,%rax,8), %r10  # 该行首地址
    xorl %r11d, %r11d  # 度数
    xorl %eax, %eax
.LfindDegreescol:
    cmpl %esi, %eax
    jge .LfindDegreesstore
    cmpl $1, (%r10,%rax,4)
    jne .LfindDegreesskip
    incl %r11d
.LfindDegreesskip:
    incl %eax
    jmp .LfindDegreescol
.LfindDegreesstore:
    movslq %r9d, %rax
    movl %r11d, (%r8,%rax,4)
    incl %r9d
    jmp .LfindDegreesrow
.LfindDegreesdone:
    movl %esi, (%rcx)
    movq %r8, %rax
    ret
    .section .note.GNU-stack,"",@progbits

