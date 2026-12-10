# LeetCode 1213. Intersection of Three Sorted Arrays
# int *arraysIntersection(int *arr1, int arr1Size,
#                         int *arr2, int arr2Size,
#                         int *arr3, int arr3Size,
#                         int *returnSize)
# 三个指针分别扫描有序数组：相等时写入答案并同时前进，否则前进最小的那个。
#
# System V AMD64 ABI:
#   rdi = arr1, esi = arr1Size, rdx = arr2, ecx = arr2Size,
#   r8 = arr3, r9d = arr3Size, 8(%rsp) = returnSize

    .text
    .globl  arraysIntersection
    .type   arraysIntersection, @function
arraysIntersection:
    movq    8(%rsp), %r10           # returnSize
    pushq   %rbx
    pushq   %r12
    leaq    intersection_buffer(%rip), %rbx
    xorl    %r12d, %r12d            # 输出长度

    # 用结束指针代替下标，方便比较
    movslq  %esi, %rax
    leaq    (%rdi,%rax,4), %rsi     # end1
    movslq  %ecx, %rax
    leaq    (%rdx,%rax,4), %rcx     # end2
    movslq  %r9d, %rax
    leaq    (%r8,%rax,4), %r9       # end3

.Lai_loop:
    cmpq    %rsi, %rdi
    jae     .Lai_done
    cmpq    %rcx, %rdx
    jae     .Lai_done
    cmpq    %r9, %r8
    jae     .Lai_done

    movl    (%rdi), %eax
    movl    (%rdx), %r11d
    cmpl    %r11d, %eax
    jne     .Lai_v1_vs_v2

    cmpl    (%r8), %eax
    jne     .Lai_v1_vs_v3

    movl    %eax, (%rbx,%r12,4)
    incl    %r12d
    addq    $4, %rdi
    addq    $4, %rdx
    addq    $4, %r8
    jmp     .Lai_loop

.Lai_v1_vs_v2:
    jl      .Lai_advance1
    addq    $4, %rdx
    jmp     .Lai_loop

.Lai_v1_vs_v3:
    jl      .Lai_advance1
    addq    $4, %r8
    jmp     .Lai_loop

.Lai_advance1:
    addq    $4, %rdi
    jmp     .Lai_loop

.Lai_done:
    movl    %r12d, (%r10)
    movq    %rbx, %rax
    popq    %r12
    popq    %rbx
    ret
    .size   arraysIntersection, .-arraysIntersection

    .bss
    .align  4
intersection_buffer:
    .zero   4096

    .section .note.GNU-stack,"",@progbits