# LeetCode 1337. The K Weakest Rows in a Matrix
# int *kWeakestRows(int **mat, int matSize, int *matColSize, int k, int *returnSize)
# 先统计每行的 1 的数量，然后做 k 轮稳定选择：
# 每轮挑选未使用行中 1 最少的一行，数量相同则下标更小者优先。
#
# System V AMD64 ABI:
#   rdi = mat, esi = matSize, rdx = matColSize, ecx = k, r8 = returnSize

    .text
    .globl  kWeakestRows
    .type   kWeakestRows, @function
kWeakestRows:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # mat
    movl    %esi, %r12d             # matSize
    movl    %ecx, %r13d             # k
    movq    %r8, %r10               # returnSize
    movq    %rdx, %r11              # matColSize
    leaq    weak_counts(%rip), %r8
    leaq    weak_result(%rip), %r9
    leaq    weak_used(%rip), %rdi

    # 统计每行的 1 的数量
    xorl    %ecx, %ecx
.Lkw_count_rows:
    cmpl    %r12d, %ecx
    jge     .Lkw_clear_used
    movq    (%rbx,%rcx,8), %rax
    movl    (%r11,%rcx,4), %edx
    xorl    %esi, %esi
    xorl    %r15d, %r15d
.Lkw_count_cols:
    cmpl    %edx, %esi
    jge     .Lkw_store_count
    cmpl    $0, (%rax,%rsi,4)
    je      .Lkw_col_next
    incl    %r15d
.Lkw_col_next:
    incl    %esi
    jmp     .Lkw_count_cols
.Lkw_store_count:
    movl    %r15d, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lkw_count_rows

.Lkw_clear_used:
    xorl    %ecx, %ecx
.Lkw_clear_loop:
    cmpl    %r12d, %ecx
    jge     .Lkw_select_start
    movb    $0, (%rdi,%rcx)
    incl    %ecx
    jmp     .Lkw_clear_loop

.Lkw_select_start:
    xorl    %r14d, %r14d            # 已输出的行数
.Lkw_select:
    cmpl    %r13d, %r14d
    jge     .Lkw_done
    movl    $-1, %r15d              # 最优行
    movl    $0x7fffffff, %edx       # 最优行的 1 数量
    xorl    %ecx, %ecx
.Lkw_scan:
    cmpl    %r12d, %ecx
    jge     .Lkw_chosen
    cmpb    $0, (%rdi,%rcx)
    jne     .Lkw_scan_next
    movl    (%r8,%rcx,4), %eax
    cmpl    %edx, %eax
    jge     .Lkw_scan_next
    movl    %eax, %edx
    movl    %ecx, %r15d
.Lkw_scan_next:
    incl    %ecx
    jmp     .Lkw_scan

.Lkw_chosen:
    movb    $1, (%rdi,%r15)
    movl    %r15d, (%r9,%r14,4)
    incl    %r14d
    jmp     .Lkw_select

.Lkw_done:
    movl    %r13d, (%r10)
    movq    %r9, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   kWeakestRows, .-kWeakestRows

    .bss
    .align  4
weak_counts:
    .zero   4096
weak_result:
    .zero   4096
weak_used:
    .zero   1024

    .section .note.GNU-stack,"",@progbits