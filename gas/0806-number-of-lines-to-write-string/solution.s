# LeetCode 806. Number of Lines To Write String
# int *numberOfLines(int *widths, int widthsSize, char *s, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = widths, esi = 26, rdx = s, rcx = returnSize
# 每行最多 100 个单位宽度，模拟换行

    .text
    .globl  numberOfLines
    .type   numberOfLines, @function
numberOfLines:
    leaq    lines_result(%rip), %r8
    movl    $2, (%rcx)
    movl    $1, %eax                # 行数
    xorl    %r9d, %r9d              # 当前行宽度
.Lnol_loop:
    movzbl  (%rdx), %r10d
    testb   %r10b, %r10b
    jz      .Lnol_done
    subl    $97, %r10d              # - 'a'
    movl    (%rdi,%r10,4), %r11d
    addl    %r11d, %r9d
    cmpl    $100, %r9d
    jle     .Lnol_next
    incl    %eax                    # 换行
    movl    %r11d, %r9d
.Lnol_next:
    incq    %rdx
    jmp     .Lnol_loop
.Lnol_done:
    movl    %eax, (%r8)
    movl    %r9d, 4(%r8)
    movq    %r8, %rax
    ret
    .size   numberOfLines, .-numberOfLines

    .bss
    .align  4
lines_result:
    .zero   8

    .section .note.GNU-stack,"",@progbits
