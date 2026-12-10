# LeetCode 594. Longest Harmonious Subsequence
# int findLHS(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize
# 升序排序后统计每段相同值的长度，相邻两段值差为 1 时长度和即候选答案

    .text
    .globl  findLHS
    .type   findLHS, @function
findLHS:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx
    movl    %esi, %r12d
    movq    %rbx, %rdi
    movl    %r12d, %esi
    call    .Lsort_int
    xorl    %eax, %eax              # 最优长度
    movl    $0x7fffffff, %r8d       # 上一段的值
    xorl    %r9d, %r9d              # 上一段的长度
    xorl    %ecx, %ecx              # 下标
.Llhs_loop:
    cmpl    %r12d, %ecx
    jge     .Llhs_done
    movl    (%rbx,%rcx,4), %edx     # 当前段的值
    movl    %ecx, %r10d
.Llhs_run:
    cmpl    %r12d, %r10d
    jge     .Llhs_run_done
    cmpl    (%rbx,%r10,4), %edx
    jne     .Llhs_run_done
    incl    %r10d
    jmp     .Llhs_run
.Llhs_run_done:
    movl    %r10d, %r11d
    subl    %ecx, %r11d             # 当前段长度
    cmpl    $0x7fffffff, %r8d
    je      .Llhs_no_prev
    movl    %r8d, %r13d
    incl    %r13d
    cmpl    %edx, %r13d
    jne     .Llhs_no_prev           # 值差不为 1
    movl    %r9d, %r14d
    addl    %r11d, %r14d
    cmpl    %eax, %r14d
    jle     .Llhs_no_prev
    movl    %r14d, %eax
.Llhs_no_prev:
    movl    %edx, %r8d
    movl    %r11d, %r9d
    movl    %r10d, %ecx
    jmp     .Llhs_loop
.Llhs_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   findLHS, .-findLHS

# 插入排序：%rdi = 数组，%esi = 长度
.Lsort_int:
    movl    $1, %ecx
.Lsi3_outer:
    cmpl    %esi, %ecx
    jge     .Lsi3_done
    movl    (%rdi,%rcx,4), %eax
    movl    %ecx, %edx
    decl    %edx
.Lsi3_inner:
    cmpl    $0, %edx
    jl      .Lsi3_place
    movl    (%rdi,%rdx,4), %r8d
    cmpl    %eax, %r8d
    jle     .Lsi3_place
    movl    %r8d, 4(%rdi,%rdx,4)
    decl    %edx
    jmp     .Lsi3_inner
.Lsi3_place:
    movl    %edx, %r9d
    incl    %r9d
    movl    %eax, (%rdi,%r9,4)
    incl    %ecx
    jmp     .Lsi3_outer
.Lsi3_done:
    ret

    .section .note.GNU-stack,"",@progbits