# LeetCode 2397. Maximum Rows Covered by Columns
# int maximumRows(int **matrix, int matrixSize, int *matrixColSize, int numSelect)
# 把每一行压缩成列位掩码，再枚举所有大小为 numSelect 的列集合，
# 统计被完全覆盖的行数。
#
# System V AMD64 ABI: rdi = matrix, esi = matrixSize, rdx = matrixColSize,
#                     ecx = numSelect, 返回值 eax

    .text
    .globl  maximumRows
    .type   maximumRows, @function
maximumRows:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %esi, %r12d             # matrixSize
    movl    %ecx, %r13d             # numSelect
    movl    (%rdx), %ebx            # 列数 n
    leaq    mr_rows(%rip), %r14

    # 构造每行的位掩码
    xorl    %ecx, %ecx
.Lmrw_build_rows:
    cmpl    %r12d, %ecx
    jge     .Lmrw_enum_setup
    movq    (%rdi,%rcx,8), %r8
    xorl    %eax, %eax
    xorl    %edx, %edx
.Lmrw_build_cols:
    cmpl    %ebx, %edx
    jge     .Lmrw_store_row
    cmpl    $0, (%r8,%rdx,4)
    je      .Lmrw_next_col
    btsl    %edx, %eax              # 第 edx 列被占用
.Lmrw_next_col:
    incl    %edx
    jmp     .Lmrw_build_cols
.Lmrw_store_row:
    movl    %eax, (%r14,%rcx,4)
    incl    %ecx
    jmp     .Lmrw_build_rows

.Lmrw_enum_setup:
    movl    $1, %r15d
    movl    %ebx, %ecx
    shll    %cl, %r15d              # 列集合总数 2^n
    xorl    %ebp, %ebp              # 当前列集合
    xorl    %r8d, %r8d              # 最优覆盖行数

.Lmrw_enum:
    cmpl    %r15d, %ebp
    jge     .Lmrw_done

    # 统计当前列集合的 popcount
    movl    %ebp, %eax
    xorl    %edx, %edx
.Lmrw_popcount:
    testl   %eax, %eax
    jz      .Lmrw_pc_done
    movl    %eax, %ecx
    andl    $1, %ecx
    addl    %ecx, %edx
    shrl    $1, %eax
    jmp     .Lmrw_popcount
.Lmrw_pc_done:
    cmpl    %r13d, %edx
    jne     .Lmrw_enum_next

    movl    %ebp, %eax
    notl    %eax                    # 未选中的列
    xorl    %r9d, %r9d              # 覆盖行计数
    xorl    %r10d, %r10d
.Lmrw_count_rows:
    cmpl    %r12d, %r10d
    jge     .Lmrw_count_done
    movl    (%r14,%r10,4), %edx
    andl    %eax, %edx
    jnz     .Lmrw_row_skip          # 该行仍有未覆盖的 1
    incl    %r9d
.Lmrw_row_skip:
    incl    %r10d
    jmp     .Lmrw_count_rows
.Lmrw_count_done:
    cmpl    %r8d, %r9d
    jle     .Lmrw_enum_next
    movl    %r9d, %r8d
.Lmrw_enum_next:
    incl    %ebp
    jmp     .Lmrw_enum

.Lmrw_done:
    movl    %r8d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maximumRows, .-maximumRows

    .bss
    .align  8
mr_rows:
    .zero   128

    .section .note.GNU-stack,"",@progbits