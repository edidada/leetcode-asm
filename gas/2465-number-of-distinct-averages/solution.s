# LeetCode 2465. Number of Distinct Averages
# int distinctAverages(int *nums, int numsSize)
# 排序后每次取首尾两个数求和，用两两比较统计不同的和（和唯一决定平均数）。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  distinctAverages
    .type   distinctAverages, @function
distinctAverages:
    subq    $8, %rsp
    call    .Lsort_int
    addq    $8, %rsp
    leaq    da_sum(%rip), %r8
    xorl    %ecx, %ecx
    movl    %esi, %edx
    decl    %edx
    xorl    %r9d, %r9d
.Lda_gather:
    cmpl    %edx, %ecx
    jge     .Lda_count_setup
    movl    (%rdi,%rcx,4), %eax
    addl    (%rdi,%rdx,4), %eax
    movl    %eax, (%r8,%r9,4)
    incl    %ecx
    decl    %edx
    incl    %r9d
    jmp     .Lda_gather
.Lda_count_setup:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lda_outer:
    cmpl    %r9d, %ecx
    jge     .Lda_done
    movl    (%r8,%rcx,4), %edx
    xorl    %r10d, %r10d
.Lda_inner:
    cmpl    %ecx, %r10d
    jge     .Lda_new_sum
    cmpl    (%r8,%r10,4), %edx
    je      .Lda_skip
    incl    %r10d
    jmp     .Lda_inner
.Lda_new_sum:
    incl    %eax
.Lda_skip:
    incl    %ecx
    jmp     .Lda_outer
.Lda_done:
    ret
    .size   distinctAverages, .-distinctAverages

# 插入排序（升序）：rdi = 数组, esi = 长度
.Lsort_int:
    movl    $1, %ecx
.Lsi_outer:
    cmpl    %esi, %ecx
    jge     .Lsi_done
    movl    (%rdi,%rcx,4), %eax
    movl    %ecx, %edx
    decl    %edx
.Lsi_inner:
    cmpl    $0, %edx
    jl      .Lsi_place
    movl    (%rdi,%rdx,4), %r8d
    cmpl    %eax, %r8d
    jle     .Lsi_place
    movl    %r8d, 4(%rdi,%rdx,4)
    decl    %edx
    jmp     .Lsi_inner
.Lsi_place:
    movl    %edx, %r9d
    incl    %r9d
    movl    %eax, (%rdi,%r9,4)
    incl    %ecx
    jmp     .Lsi_outer
.Lsi_done:
    ret

    .bss
    .align  4
da_sum:
    .zero   512

    .section .note.GNU-stack,"",@progbits