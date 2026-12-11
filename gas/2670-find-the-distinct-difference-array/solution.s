# LeetCode 2670. Find the Distinct Difference Array
# int *distinctDifferenceArray(int *nums, int numsSize, int *returnSize)
# 对每个下标分别统计前缀与后缀的不同元素个数，两者相减得到答案。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  distinctDifferenceArray
    .type   distinctDifferenceArray, @function
distinctDifferenceArray:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    leaq    dd_len(%rip), %rbx
    leaq    dd_pre(%rip), %rbp
    leaq    dd_suf(%rip), %r12
    leaq    dd_res(%rip), %r13
    movl    %esi, (%rdx)
    xorl    %ecx, %ecx
.Ldd_clear:
    cmpl    $128, %ecx
    jge     .Ldd_outer_setup
    movl    $0, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Ldd_clear
.Ldd_outer_setup:
    xorl    %ecx, %ecx
.Ldd_outer:
    cmpl    %esi, %ecx
    jge     .Ldd_done
    movl    %ecx, %r8d
    incl    %r8d
    xorl    %eax, %eax
.Ldd_pre:
    cmpl    %r8d, %eax
    jge     .Ldd_pre_done
    movl    (%rdi,%rax,4), %r9d
    incl    (%rbx,%r9,4)
    incl    %eax
    jmp     .Ldd_pre
.Ldd_pre_done:
    xorl    %eax, %eax
    xorl    %r9d, %r9d
.Ldd_cnt_pre:
    cmpl    $128, %eax
    jge     .Ldd_pre_count_done
    cmpl    $0, (%rbx,%rax,4)
    je      .Ldd_cp_next
    incl    %r9d
.Ldd_cp_next:
    incl    %eax
    jmp     .Ldd_cnt_pre
.Ldd_pre_count_done:
    movl    %r9d, (%rbp,%rcx,4)
    xorl    %eax, %eax
.Ldd_pre_clear:
    cmpl    $128, %eax
    jge     .Ldd_suf_setup
    movl    $0, (%rbx,%rax,4)
    incl    %eax
    jmp     .Ldd_pre_clear
.Ldd_suf_setup:
    movl    %r8d, %eax
.Ldd_suf:
    cmpl    %esi, %eax
    jge     .Ldd_suf_done
    movl    (%rdi,%rax,4), %r9d
    incl    (%rbx,%r9,4)
    incl    %eax
    jmp     .Ldd_suf
.Ldd_suf_done:
    xorl    %eax, %eax
    xorl    %r9d, %r9d
.Ldd_cnt_suf:
    cmpl    $128, %eax
    jge     .Ldd_suf_count_done
    cmpl    $0, (%rbx,%rax,4)
    je      .Ldd_cs_next
    incl    %r9d
.Ldd_cs_next:
    incl    %eax
    jmp     .Ldd_cnt_suf
.Ldd_suf_count_done:
    movl    %r9d, (%r12,%rcx,4)
    xorl    %eax, %eax
.Ldd_suf_clear:
    cmpl    $128, %eax
    jge     .Ldd_combine
    movl    $0, (%rbx,%rax,4)
    incl    %eax
    jmp     .Ldd_suf_clear
.Ldd_combine:
    movl    (%rbp,%rcx,4), %eax
    subl    %r9d, %eax
    movl    %eax, (%r13,%rcx,4)
    incl    %ecx
    jmp     .Ldd_outer
.Ldd_done:
    movq    %r13, %rax
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   distinctDifferenceArray, .-distinctDifferenceArray

    .bss
    .align  4
dd_res:
    .zero   512
dd_len:
    .zero   512
dd_pre:
    .zero   512
dd_suf:
    .zero   512

    .section .note.GNU-stack,"",@progbits