# LeetCode 56. Merge Intervals
# int *mergeIntervals(int **intervals, int n, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = intervals, esi = n, rdx = returnSize
# 拷贝到静态数组后插入排序，再顺序合并为扁平 [l0, r0, l1, r1, ...]

    .text
    .globl  mergeIntervals
    .type   mergeIntervals, @function
mergeIntervals:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdx, %r12              # returnSize
    leaq    mi_start(%rip), %r13
    leaq    mi_end(%rip), %r14
    xorl    %ecx, %ecx
.Lmi_copy:
    cmpl    %esi, %ecx
    jge     .Lmi_sort
    movq    (%rdi,%rcx,8), %rax
    movl    (%rax), %r15d
    movl    %r15d, (%r13,%rcx,4)
    movl    4(%rax), %r15d
    movl    %r15d, (%r14,%rcx,4)
    incl    %ecx
    jmp     .Lmi_copy
.Lmi_sort:
    movl    $1, %ecx                # 插入排序
.Lmi_si:
    cmpl    %esi, %ecx
    jge     .Lmi_merge
    movl    (%r13,%rcx,4), %ebx     # 待插入的 start
    movl    (%r14,%rcx,4), %r15d    # 待插入的 end
    movl    %ecx, %edx
    decl    %edx
.Lmi_sj:
    cmpl    $0, %edx
    jl      .Lmi_place
    cmpl    %ebx, (%r13,%rdx,4)
    jle     .Lmi_place
    movl    (%r13,%rdx,4), %eax
    movl    %eax, 4(%r13,%rdx,4)    # 后移一位
    movl    (%r14,%rdx,4), %eax
    movl    %eax, 4(%r14,%rdx,4)
    decl    %edx
    jmp     .Lmi_sj
.Lmi_place:
    incl    %edx
    movl    %ebx, (%r13,%rdx,4)
    movl    %r15d, (%r14,%rdx,4)
    incl    %ecx
    jmp     .Lmi_si
.Lmi_merge:
    testl   %esi, %esi
    jz      .Lmi_empty
    leaq    mi_res(%rip), %r8
    movl    (%r13), %r9d            # 当前区间 start
    movl    (%r14), %r10d           # 当前区间 end
    movl    $1, %r11d               # 写入位置
    movl    $1, %ecx
.Lmi_loop:
    cmpl    %esi, %ecx
    jge     .Lmi_flush
    movl    (%r13,%rcx,4), %eax     # next.start
    cmpl    %r10d, %eax
    jg      .Lmi_flush_one          # 不相交，输出当前区间
    movl    (%r14,%rcx,4), %edx     # next.end
    cmpl    %r10d, %edx
    jle     .Lmi_next
    movl    %edx, %r10d             # 扩展右端点
.Lmi_next:
    incl    %ecx
    jmp     .Lmi_loop
.Lmi_flush_one:
    movl    %r9d, -4(%r8,%r11,4)
    movl    %r10d, (%r8,%r11,4)
    addl    $2, %r11d
    movl    %eax, %r9d
    movl    (%r14,%rcx,4), %r10d
    incl    %ecx
    jmp     .Lmi_loop
.Lmi_flush:
    movl    %r9d, -4(%r8,%r11,4)
    movl    %r10d, (%r8,%r11,4)
    movl    %r11d, %eax
    incl    %eax
    shrl    $1, %eax                # 区间个数
    movl    %eax, (%r12)
    movq    %r8, %rax
    jmp     .Lmi_out
.Lmi_empty:
    movl    $0, (%r12)
    xorl    %eax, %eax
.Lmi_out:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   mergeIntervals, .-mergeIntervals

    .bss
    .align  4
mi_start:
    .zero   40000
mi_end:
    .zero   40000
mi_res:
    .zero   80000

    .section .note.GNU-stack,"",@progbits