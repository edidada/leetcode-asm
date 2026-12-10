# LeetCode 119. Pascal's Triangle II
# int *getRow(int rowIndex, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = rowIndex, rsi = returnSize
# 同一块静态缓冲上原地滚动：先补行尾 1，再从后往前累加左上角值

    .text
    .globl  getRow
    .type   getRow, @function
getRow:
    leaq    pascal_row(%rip), %r8
    movl    $1, (%r8)
    movl    %edi, (%rsi)
    incl    (%rsi)                  # *returnSize = rowIndex + 1
    xorl    %ecx, %ecx
.Lpr_loop:
    cmpl    %edi, %ecx
    jge     .Lpr_done
    movl    %ecx, %edx
    incl    %edx
    movl    $1, (%r8,%rdx,4)        # 行尾 1
    movl    %ecx, %edx
.Lpr_inner:
    cmpl    $0, %edx
    jle     .Lpr_next_row
    movl    -4(%r8,%rdx,4), %r9d
    addl    %r9d, (%r8,%rdx,4)
    decl    %edx
    jmp     .Lpr_inner
.Lpr_next_row:
    incl    %ecx
    jmp     .Lpr_loop
.Lpr_done:
    movq    %r8, %rax
    ret
    .size   getRow, .-getRow

    .bss
    .align  4
pascal_row:
    .zero   160

    .section .note.GNU-stack,"",@progbits