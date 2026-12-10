# LeetCode 1577. Number of Ways Where Square of Number Is Equal to Product of Two Numbers
# int numTriplets(int *nums1, int nums1Size, int *nums2, int nums2Size)
# 分别统计 nums1[i]^2 == nums2[j]*nums2[k] 与反向的答案。
# 先把两个数组计数排序，再对每个平方目标用双指针统计乘积相等的无序对。
#
# System V AMD64 ABI: rdi = nums1, esi = nums1Size,
#                     rdx = nums2, ecx = nums2Size

    .text
    .globl  numTriplets
    .type   numTriplets, @function
numTriplets:
    pushq   %rbp
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp                # 保持调用前 16 字节栈对齐
    movq    %rdi, %rbx              # nums1
    movl    %esi, %r12d             # n1
    movq    %rdx, %r13              # nums2
    movl    %ecx, %r14d             # n2

    movq    %rbx, %rdi
    movl    %r12d, %esi
    leaq    pairs_sorted1(%rip), %rdx
    call    .Lsort_asc

    movq    %r13, %rdi
    movl    %r14d, %esi
    leaq    pairs_sorted2(%rip), %rdx
    call    .Lsort_asc

    xorl    %r15d, %r15d            # 总答案
    xorl    %ebp, %ebp
.Lnt_loop1:
    cmpl    %r12d, %ebp
    jge     .Lnt_loop2_init
    movl    (%rbx,%rbp,4), %eax
    imulq   %rax, %rax              # target = nums1[i]^2
    movq    %rax, %rdx
    leaq    pairs_sorted2(%rip), %rdi
    movl    %r14d, %esi
    call    .Lcount_pairs
    addq    %rax, %r15
    incl    %ebp
    jmp     .Lnt_loop1

.Lnt_loop2_init:
    xorl    %ebp, %ebp
.Lnt_loop2:
    cmpl    %r14d, %ebp
    jge     .Lnt_finish
    movl    (%r13,%rbp,4), %eax
    imulq   %rax, %rax
    movq    %rax, %rdx
    leaq    pairs_sorted1(%rip), %rdi
    movl    %r12d, %esi
    call    .Lcount_pairs
    addq    %rax, %r15
    incl    %ebp
    jmp     .Lnt_loop2

.Lnt_finish:
    movl    %r15d, %eax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    popq    %rbp
    ret
    .size   numTriplets, .-numTriplets

# void sort_asc(int *src, int n, int *dst)
# rdi = src, esi = n, rdx = dst；使用计数排序（值域 0..100000）
.Lsort_asc:
    leaq    pairs_count(%rip), %r8
    xorl    %ecx, %ecx
.Lsa_zero:
    cmpl    $100001, %ecx
    jge     .Lsa_count_init
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lsa_zero
.Lsa_count_init:
    xorl    %ecx, %ecx
.Lsa_count:
    cmpl    %esi, %ecx
    jge     .Lsa_build
    movl    (%rdi,%rcx,4), %eax
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lsa_count
.Lsa_build:
    xorl    %ecx, %ecx              # 当前值
    xorl    %r9d, %r9d              # 输出下标
.Lsa_build_loop:
    cmpl    $100001, %ecx
    jge     .Lsa_done
    movl    (%r8,%rcx,4), %r10d
    testl   %r10d, %r10d
    jz      .Lsa_next_value
.Lsa_repeat:
    movl    %ecx, (%rdx,%r9,4)
    incl    %r9d
    decl    %r10d
    jnz     .Lsa_repeat
.Lsa_next_value:
    incl    %ecx
    jmp     .Lsa_build_loop
.Lsa_done:
    ret

# long count_pairs(int *a, int n, long long target)
# rdi = a, esi = n, rdx = target；返回乘积等于 target 的无序对个数
.Lcount_pairs:
    xorl    %eax, %eax              # 答案
    xorl    %r8d, %r8d              # 左指针
    movl    %esi, %r9d
    decl    %r9d                    # 右指针
.Lcp_loop:
    cmpl    %r9d, %r8d
    jge     .Lcp_done
    movl    (%rdi,%r8,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    movq    %r10, %rcx
    imulq   %r11, %rcx
    cmpq    %rdx, %rcx
    jl      .Lcp_less
    jg      .Lcp_greater

    cmpl    %r11d, %r10d
    je      .Lcp_same
    xorl    %ecx, %ecx              # 左侧相同值个数
.Lcp_dup_low:
    cmpl    %r10d, (%rdi,%r8,4)
    jne     .Lcp_dup_low_done
    incl    %ecx
    incl    %r8d
    jmp     .Lcp_dup_low
.Lcp_dup_low_done:
    xorl    %esi, %esi              # 右侧相同值个数
.Lcp_dup_high:
    cmpl    %r11d, (%rdi,%r9,4)
    jne     .Lcp_dup_high_done
    incl    %esi
    decl    %r9d
    jmp     .Lcp_dup_high
.Lcp_dup_high_done:
    imull   %esi, %ecx
    addl    %ecx, %eax
    jmp     .Lcp_loop

.Lcp_same:
    movl    %r9d, %ecx
    subl    %r8d, %ecx
    incl    %ecx                    # 相同元素个数
    movl    %ecx, %esi
    decl    %esi
    imull   %esi, %ecx
    shrl    $1, %ecx                # C(cnt, 2)
    addl    %ecx, %eax
    jmp     .Lcp_done

.Lcp_less:
    incl    %r8d
    jmp     .Lcp_loop
.Lcp_greater:
    decl    %r9d
    jmp     .Lcp_loop
.Lcp_done:
    ret

    .bss
    .align  4
pairs_sorted1:
    .zero   400000
pairs_sorted2:
    .zero   400000
pairs_count:
    .zero   400004

    .section .note.GNU-stack,"",@progbits