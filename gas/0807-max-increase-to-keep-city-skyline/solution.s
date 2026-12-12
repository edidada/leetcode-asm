# LeetCode 807. Max Increase to Keep City Skyline
# int maxIncreaseFixing(int **grid, int gridSize, int *gridColSize)
#
# 每格上限 = min(本行最大值, 本列最大值)，累加差值。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

    .text
    .globl  maxIncreaseFixing
    .type   maxIncreaseFixing, @function
maxIncreaseFixing:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    subq    $8, %rsp

    movl    %esi, %r12d             # 行数
    movl    (%rdx), %r13d           # 列数

    leaq    rmax(%rip), %rbx
    xorl    %eax, %eax
    movl    $256, %ecx
.Lmi_clr:
    movl    $0, (%rbx)
    addq    $4, %rbx
    decl    %ecx
    jnz     .Lmi_clr

    xorl    %r14d, %r14d            # 行
.Lmi_scan_row:
    cmpl    %r12d, %r14d
    jge     .Lmi_scan_done
    movslq  %r14d, %rax
    movq    (%rdi,%rax,8), %rsi
    leaq    rmax(%rip), %rbx
    leaq    cmax(%rip), %r8
    xorl    %ecx, %ecx
.Lmi_scan_col:
    cmpl    %r13d, %ecx
    jge     .Lmi_next_row
    movslq  %ecx, %rax
    movl    (%rsi,%rax,4), %r9d
    cmpl    (%rbx,%r14,4), %r9d
    jle     .Lmi_m1
    movl    %r9d, (%rbx,%r14,4)
.Lmi_m1:
    cmpl    (%r8,%rax,4), %r9d
    jle     .Lmi_m2
    movl    %r9d, (%r8,%rax,4)
.Lmi_m2:
    incl    %ecx
    jmp     .Lmi_scan_col
.Lmi_next_row:
    incl    %r14d
    jmp     .Lmi_scan_row
.Lmi_scan_done:

    xorl    %r9d, %r9d              # 总和
    xorl    %r14d, %r14d
.Lmi_sum_row:
    cmpl    %r12d, %r14d
    jge     .Lmi_done
    movslq  %r14d, %rax
    movq    (%rdi,%rax,8), %rsi
    leaq    rmax(%rip), %rbx
    leaq    cmax(%rip), %r8
    xorl    %ecx, %ecx
.Lmi_sum_col:
    cmpl    %r13d, %ecx
    jge     .Lmi_next_sum
    movslq  %ecx, %rax
    movl    (%rbx,%r14,4), %r10d
    cmpl    (%r8,%rax,4), %r10d
    jle     .Lmi_lim
    movl    (%r8,%rax,4), %r10d
.Lmi_lim:
    subl    (%rsi,%rax,4), %r10d
    addl    %r10d, %r9d
    incl    %ecx
    jmp     .Lmi_sum_col
.Lmi_next_sum:
    incl    %r14d
    jmp     .Lmi_sum_row
.Lmi_done:
    movl    %r9d, %eax
    addq    $8, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maxIncreaseFixing, .-maxIncreaseFixing

    .bss
    .align  4
rmax:
    .zero   512
cmax:
    .zero   512

    .section .note.GNU-stack,"",@progbits
