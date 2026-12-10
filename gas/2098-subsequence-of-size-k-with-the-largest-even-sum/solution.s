# LeetCode 2098. Subsequence of Size K With the Largest Even Sum
# long long largestEvenSum(int *nums, int numsSize, int k)
# 升序排序后取最大的 k 个；若和为奇数，尝试一次换入换出修正奇偶性：
#   去掉 k 个中最小的奇数，换入剩余中最大的偶数；
#   去掉 k 个中最小的偶数，换入剩余中最大的奇数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

    .text
    .globl  largestEvenSum
    .type   largestEvenSum, @function
largestEvenSum:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # n
    movl    %edx, %r14d             # k

    movq    %r12, %rdi
    movl    %r13d, %esi
    call    .Lheap_sort

    # 最大的 k 个元素之和（64 位）
    xorl    %ebx, %ebx
    movl    %r13d, %ecx
    subl    %r14d, %ecx             # n - k
.Lle_sum_loop:
    cmpl    %r13d, %ecx
    jge     .Lle_sum_done
    movslq  (%r12,%rcx,4), %rax
    addq    %rax, %rbx
    incl    %ecx
    jmp     .Lle_sum_loop
.Lle_sum_done:
    testb   $1, %bl
    jz      .Lle_answer             # 已经是偶数

    movl    $0x7fffffff, %r8d       # 最大 k 个中最小的奇数
    movl    $0x7fffffff, %r9d       # 最大 k 个中最小的偶数
    movl    $-1, %r10d              # 剩余中最大的偶数
    movl    $-1, %r11d              # 剩余中最大的奇数

    # 前 k 大：下标 n-k .. n-1
    movl    %r13d, %ecx
    subl    %r14d, %ecx
.Lle_top_loop:
    cmpl    %r13d, %ecx
    jge     .Lle_top_done
    movl    (%r12,%rcx,4), %eax
    testb   $1, %al
    jz      .Lle_top_even
    cmpl    %r8d, %eax
    cmovl   %eax, %r8d
    jmp     .Lle_top_next
.Lle_top_even:
    cmpl    %r9d, %eax
    cmovl   %eax, %r9d
.Lle_top_next:
    incl    %ecx
    jmp     .Lle_top_loop
.Lle_top_done:

    # 剩余部分：下标 0 .. n-k-1，升序扫描，后出现的更大
    xorl    %ecx, %ecx
    movl    %r13d, %edx
    subl    %r14d, %edx
.Lle_out_loop:
    cmpl    %edx, %ecx
    jge     .Lle_out_done
    movl    (%r12,%rcx,4), %eax
    testb   $1, %al
    jz      .Lle_out_even
    movl    %eax, %r11d
    jmp     .Lle_out_next
.Lle_out_even:
    movl    %eax, %r10d
.Lle_out_next:
    incl    %ecx
    jmp     .Lle_out_loop
.Lle_out_done:

    movq    $-1, %rax
    # 方案一：去掉最小奇数，加入最大偶数
    cmpl    $0x7fffffff, %r8d
    je      .Lle_cand2
    cmpl    $-1, %r10d
    je      .Lle_cand2
    movslq  %r8d, %rcx
    movslq  %r10d, %rdx
    movq    %rbx, %rsi
    subq    %rcx, %rsi
    addq    %rdx, %rsi
    cmpq    %rax, %rsi
    cmovg   %rsi, %rax
.Lle_cand2:
    # 方案二：去掉最小偶数，加入最大奇数
    cmpl    $0x7fffffff, %r9d
    je      .Lle_answer
    cmpl    $-1, %r11d
    je      .Lle_answer
    movslq  %r9d, %rcx
    movslq  %r11d, %rdx
    movq    %rbx, %rsi
    subq    %rcx, %rsi
    addq    %rdx, %rsi
    cmpq    %rax, %rsi
    cmovg   %rsi, %rax
.Lle_answer:
    testb   $1, %bl
    jnz     .Lle_ret
    movq    %rbx, %rax
.Lle_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   largestEvenSum, .-largestEvenSum

# void heap_sort(int *a, int n)  — 升序堆排序
.Lheap_sort:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    movq    %rdi, %r12
    movl    %esi, %r13d

    movl    %r13d, %ebx
    sarl    $1, %ebx
    decl    %ebx                    # start = n/2 - 1
.Llh_build:
    testl   %ebx, %ebx
    js      .Llh_build_done
    movq    %r12, %rdi
    movl    %ebx, %esi
    movl    %r13d, %edx
    call    .Llh_sift_down
    decl    %ebx
    jmp     .Llh_build
.Llh_build_done:
    movl    %r13d, %ebx
    decl    %ebx                    # end = n - 1
.Llh_extract:
    testl   %ebx, %ebx
    jle     .Llh_done
    movl    (%r12), %eax
    movl    (%r12,%rbx,4), %ecx
    movl    %ecx, (%r12)
    movl    %eax, (%r12,%rbx,4)
    movq    %r12, %rdi
    xorl    %esi, %esi
    movl    %ebx, %edx
    call    .Llh_sift_down
    decl    %ebx
    jmp     .Llh_extract
.Llh_done:
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

# void sift_down(int *a, int root, int end)  — end 为开区间
.Llh_sift_down:
    movl    %esi, %ecx
.Llh_sd_loop:
    leal    1(%rcx,%rcx), %r8d      # child = 2*root + 1
    cmpl    %edx, %r8d
    jge     .Llh_sd_done
    leal    1(%r8), %r9d
    cmpl    %edx, %r9d
    jge     .Llh_sd_no_right
    movl    (%rdi,%r8,4), %eax
    movl    (%rdi,%r9,4), %r10d
    cmpl    %r10d, %eax
    jge     .Llh_sd_no_right
    movl    %r9d, %r8d
.Llh_sd_no_right:
    movl    (%rdi,%rcx,4), %eax
    movl    (%rdi,%r8,4), %r10d
    cmpl    %r10d, %eax
    jge     .Llh_sd_done
    movl    %r10d, (%rdi,%rcx,4)
    movl    %eax, (%rdi,%r8,4)
    movl    %r8d, %ecx
    jmp     .Llh_sd_loop
.Llh_sd_done:
    ret

    .section .note.GNU-stack,"",@progbits