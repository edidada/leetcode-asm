# LeetCode 1985. Find the Kth Largest Integer in the Array
# char *kthLargestNumber(char **nums, int numsSize, int k)
# 按数值把字符串升序排序（先比长度，再逐位比较），返回下标 numsSize - k。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

    .text
    .globl  kthLargestNumber
    .type   kthLargestNumber, @function
kthLargestNumber:
    pushq   %rbx
    pushq   %r12
    movq    %rdi, %rbx
    movl    %esi, %r12d
    subl    %edx, %r12d             # 第 k 大对应升序下标 n - k
    call    .Lsort_strings
    movslq  %r12d, %rax
    movq    (%rbx,%rax,8), %rax
    popq    %r12
    popq    %rbx
    ret
    .size   kthLargestNumber, .-kthLargestNumber

# int str_gt(const char *a, const char *b)
# a 的数值大于 b 时返回 1，否则返回 0。
.Lstr_gt:
    xorl    %ecx, %ecx
.Lgt_len_a:
    cmpb    $0, (%rdi,%rcx)
    je      .Lgt_len_a_done
    incl    %ecx
    jmp     .Lgt_len_a
.Lgt_len_a_done:
    xorl    %edx, %edx
.Lgt_len_b:
    cmpb    $0, (%rsi,%rdx)
    je      .Lgt_len_b_done
    incl    %edx
    jmp     .Lgt_len_b
.Lgt_len_b_done:
    cmpl    %edx, %ecx
    jg      .Lgt_greater
    jl      .Lgt_not_greater
    xorl    %r8d, %r8d
.Lgt_cmp_loop:
    cmpl    %ecx, %r8d
    jge     .Lgt_not_greater
    movb    (%rdi,%r8), %al
    cmpb    (%rsi,%r8), %al
    ja      .Lgt_greater
    jb      .Lgt_not_greater
    incl    %r8d
    jmp     .Lgt_cmp_loop
.Lgt_greater:
    movl    $1, %eax
    ret
.Lgt_not_greater:
    xorl    %eax, %eax
    ret

# void str_sift(char **a, int start, int end)
.Lstr_sift:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    %edx, %r13d
    movq    (%rbx,%r12,8), %r14

.Lsts_loop:
    leal    1(%r12,%r12), %r15d
    cmpl    %r13d, %r15d
    jge     .Lsts_place
    leal    1(%r15), %ecx
    cmpl    %r13d, %ecx
    jge     .Lsts_have_child
    movq    (%rbx,%rcx,8), %rdi
    movq    (%rbx,%r15,8), %rsi
    call    .Lstr_gt
    testl   %eax, %eax
    jz      .Lsts_have_child
    leal    2(%r12,%r12), %r15d
.Lsts_have_child:
    movq    (%rbx,%r15,8), %rdi
    movq    %r14, %rsi
    call    .Lstr_gt
    testl   %eax, %eax
    jz      .Lsts_place
    movq    (%rbx,%r15,8), %rax
    movq    %rax, (%rbx,%r12,8)
    movl    %r15d, %r12d
    jmp     .Lsts_loop

.Lsts_place:
    movq    %r14, (%rbx,%r12,8)
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

# void sort_strings(char **a, int n)
.Lsort_strings:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d
    cmpl    $2, %r12d
    jl      .Lss_done
    movl    %r12d, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lss_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lstr_sift
    decl    %r13d
    jns     .Lss_build
    movl    %r12d, %r13d
    decl    %r13d
.Lss_extract:
    movq    (%rbx), %rax
    movq    (%rbx,%r13,8), %rcx
    movq    %rcx, (%rbx)
    movq    %rax, (%rbx,%r13,8)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lstr_sift
    decl    %r13d
    jnz     .Lss_extract
.Lss_done:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .section .note.GNU-stack,"",@progbits