# LeetCode 1331. Rank Transform of an Array
# int *arrayRankTransform(int *arr, int arrSize, int *returnSize)
# 复制数组排序去重得到有序唯一序列，再对每个原值二分查找其 1-based 名次。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, rdx = returnSize

    .text
    .globl  arrayRankTransform
    .type   arrayRankTransform, @function
arrayRankTransform:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %rdx, %r14
    movl    %r13d, (%r14)
    leaq    ar_sorted(%rip), %rbx
    xorl    %ecx, %ecx
.Lrt_copy:
    cmpl    %r13d, %ecx
    jge     .Lrt_copy_done
    movl    (%r12,%rcx,4), %eax
    movl    %eax, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lrt_copy
.Lrt_copy_done:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    call    .Lsort_int
    xorl    %ecx, %ecx
    xorl    %r15d, %r15d
.Lrt_dedup:
    cmpl    %r13d, %ecx
    jge     .Lrt_dedup_done
    movl    (%rbx,%rcx,4), %eax
    testl   %r15d, %r15d
    jz      .Lrt_store
    movl    %r15d, %edx
    decl    %edx
    cmpl    (%rbx,%rdx,4), %eax
    je      .Lrt_dskip
.Lrt_store:
    movl    %eax, (%rbx,%r15,4)
    incl    %r15d
.Lrt_dskip:
    incl    %ecx
    jmp     .Lrt_dedup
.Lrt_dedup_done:
    leaq    ar_res(%rip), %r8
    xorl    %ecx, %ecx
.Lrt_out_loop:
    cmpl    %r13d, %ecx
    jge     .Lrt_done
    movl    (%r12,%rcx,4), %eax
    xorl    %edx, %edx
    movl    %r15d, %r9d
    decl    %r9d
.Lrt_bs:
    cmpl    %r9d, %edx
    jg      .Lrt_bs_miss
    movl    %edx, %r10d
    addl    %r9d, %r10d
    sarl    $1, %r10d
    movl    (%rbx,%r10,4), %r11d
    cmpl    %eax, %r11d
    je      .Lrt_bs_hit
    jl      .Lrt_bs_right
    movl    %r10d, %r9d
    decl    %r9d
    jmp     .Lrt_bs
.Lrt_bs_right:
    movl    %r10d, %edx
    incl    %edx
    jmp     .Lrt_bs
.Lrt_bs_hit:
    incl    %r10d
    movl    %r10d, (%r8,%rcx,4)
    jmp     .Lrt_next_i
.Lrt_bs_miss:
    movl    $0, (%r8,%rcx,4)
.Lrt_next_i:
    incl    %ecx
    jmp     .Lrt_out_loop
.Lrt_done:
    movq    %r8, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   arrayRankTransform, .-arrayRankTransform

# 插入排序：rdi = 数组, esi = 长度
.Lsort_int:
    movl    $1, %ecx
.Lst_outer:
    cmpl    %esi, %ecx
    jge     .Lst_done
    movl    (%rdi,%rcx,4), %eax
    movl    %ecx, %edx
    decl    %edx
.Lst_inner:
    cmpl    $0, %edx
    jl      .Lst_place
    movl    (%rdi,%rdx,4), %r8d
    cmpl    %eax, %r8d
    jle     .Lst_place
    movl    %r8d, 4(%rdi,%rdx,4)
    decl    %edx
    jmp     .Lst_inner
.Lst_place:
    movl    %edx, %r9d
    incl    %r9d
    movl    %eax, (%rdi,%r9,4)
    incl    %ecx
    jmp     .Lst_outer
.Lst_done:
    ret

    .bss
    .align  4
ar_sorted:
    .zero   400004
ar_res:
    .zero   400004

    .section .note.GNU-stack,"",@progbits