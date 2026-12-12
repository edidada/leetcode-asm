# LeetCode 4136. Minimum Operations to Make Array Palindromic
# int minOperations(int *nums, int n)
#
# 操作是「把所有 x 替换成 y」，等价于在数值之间做连通块合并。
# 对每一对对称位置 (nums[i], nums[n-1-i])，若两者不同就必须把它们并入同一个块；
# 每个块内若涉及 k 个不同数值，需要 k-1 次操作，全部相加即为答案。
# 因此：答案 = 参与过「不相等对」的数值个数 - 这些数值形成的连通块个数。
#
# 数值离散化用排序 + 去重 + 二分查找，连通块用按大小合并的并查集。
#
# System V AMD64 ABI: rdi = nums, esi = n
# GAS (AT&T syntax)

    .text

# int cmp_int(const void *a, const void *b)
.Las_cmp_int:
    movl    (%rdi), %eax
    movl    (%rsi), %edx
    subl    %edx, %eax
    ret

# int index_of(const int *arr, int d, int v) —— 在有序去重数组中二分查找
.Las_index_of:
    xorl    %eax, %eax              # lo
    leal    -1(%rsi), %ecx          # hi
.Las_idx_loop:
    cmpl    %ecx, %eax
    jg      .Las_idx_miss
    leal    (%rax,%rcx), %r8d
    shrl    $1, %r8d
    movslq  %r8d, %r9
    movl    (%rdi,%r9,4), %r10d
    cmpl    %edx, %r10d
    je      .Las_idx_hit
    jl      .Las_idx_right
    leal    -1(%r8), %ecx
    jmp     .Las_idx_loop
.Las_idx_right:
    leal    1(%r8), %eax
    jmp     .Las_idx_loop
.Las_idx_hit:
    movl    %r8d, %eax
    ret
.Las_idx_miss:
    movl    $-1, %eax
    ret

    .globl  minOperations
    .type   minOperations, @function
minOperations:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $56, %rsp
    # 0(%rsp) = i, 8(%rsp) = ia, 16(%rsp) = ib, 24(%rsp) = a,
    # 32(%rsp) = b, 40(%rsp) = 对数

    movq    %rdi, %rbx              # nums
    movl    %esi, %r12d             # n

    leaq    tmp(%rip), %rdi
    xorl    %eax, %eax
.Las_copy:
    cmpl    %r12d, %eax
    jge     .Las_copy_done
    movslq  %eax, %rcx
    movl    (%rbx,%rcx,4), %edx
    movl    %edx, (%rdi,%rcx,4)
    incl    %eax
    jmp     .Las_copy
.Las_copy_done:
    leaq    tmp(%rip), %rdi
    movslq  %r12d, %rsi
    movl    $4, %edx
    leaq    .Las_cmp_int(%rip), %rcx
    call    qsort@PLT

    # 去重
    leaq    tmp(%rip), %rdi
    xorl    %eax, %eax              # i
    xorl    %r13d, %r13d            # d
.Las_dedup:
    cmpl    %r12d, %eax
    jge     .Las_dedup_done
    movslq  %eax, %rcx
    movl    (%rdi,%rcx,4), %edx
    testl   %r13d, %r13d
    jz      .Las_dedup_put
    leal    -1(%r13), %esi
    movslq  %esi, %rsi
    cmpl    %edx, (%rdi,%rsi,4)
    je      .Las_dedup_next
.Las_dedup_put:
    movslq  %r13d, %rcx
    movl    %edx, (%rdi,%rcx,4)
    incl    %r13d
.Las_dedup_next:
    incl    %eax
    jmp     .Las_dedup
.Las_dedup_done:

    # 初始化并查集与 used 标记
    leaq    parent(%rip), %rdi
    leaq    used(%rip), %rsi
    xorl    %eax, %eax
.Las_init:
    cmpl    %r13d, %eax
    jge     .Las_init_done
    movslq  %eax, %rcx
    movl    $-1, (%rdi,%rcx,4)
    movb    $0, (%rsi,%rcx)
    incl    %eax
    jmp     .Las_init
.Las_init_done:

    movl    $0, (%rsp)
    movl    %r12d, %eax
    shrl    $1, %eax
    movl    %eax, 40(%rsp)          # 对称对数量

.Las_pairs:
    movl    (%rsp), %eax
    cmpl    40(%rsp), %eax
    jge     .Las_pairs_done
    movslq  %eax, %rcx
    movl    (%rbx,%rcx,4), %edx     # a = nums[i]
    movl    %edx, 24(%rsp)
    leal    -1(%r12), %edx
    subl    %eax, %edx
    movslq  %edx, %rdx
    movl    (%rbx,%rdx,4), %edx     # b = nums[n-1-i]
    movl    %edx, 32(%rsp)
    movl    24(%rsp), %eax
    cmpl    %edx, %eax
    je      .Las_pairs_next

    leaq    tmp(%rip), %rdi
    movl    %r13d, %esi
    movl    24(%rsp), %edx
    call    .Las_index_of
    movl    %eax, 8(%rsp)

    leaq    tmp(%rip), %rdi
    movl    %r13d, %esi
    movl    32(%rsp), %edx
    call    .Las_index_of
    movl    %eax, 16(%rsp)

    leaq    used(%rip), %rsi
    movslq  8(%rsp), %rcx
    movb    $1, (%rsi,%rcx)
    movslq  16(%rsp), %rcx
    movb    $1, (%rsi,%rcx)

    # 合并两个连通块
    leaq    parent(%rip), %r9
    movl    8(%rsp), %esi
.Las_find_a:
    movslq  %esi, %rax
    movl    (%r9,%rax,4), %edx
    testl   %edx, %edx
    js      .Las_find_a_done
    movl    %edx, %esi
    jmp     .Las_find_a
.Las_find_a_done:
    movl    %esi, %edi              # rootA
    movl    16(%rsp), %esi
.Las_find_b:
    movslq  %esi, %rax
    movl    (%r9,%rax,4), %edx
    testl   %edx, %edx
    js      .Las_find_b_done
    movl    %edx, %esi
    jmp     .Las_find_b
.Las_find_b_done:
    cmpl    %esi, %edi
    je      .Las_pairs_next
    movslq  %edi, %rax
    movl    (%r9,%rax,4), %edx      # -sizeA
    movslq  %esi, %rcx
    movl    (%r9,%rcx,4), %r8d      # -sizeB
    cmpl    %r8d, %edx
    jle     .Las_attach_b
    # A 更小，挂到 B 上
    movl    %esi, (%r9,%rax,4)
    addl    %edx, %r8d
    movl    %r8d, (%r9,%rcx,4)
    jmp     .Las_pairs_next
.Las_attach_b:
    movl    %edi, (%r9,%rcx,4)
    addl    %r8d, %edx
    movl    %edx, (%r9,%rax,4)

.Las_pairs_next:
    incl    (%rsp)
    jmp     .Las_pairs
.Las_pairs_done:

    # 统计参与过的数值个数与连通块个数
    leaq    parent(%rip), %r9
    leaq    used(%rip), %rsi
    xorl    %r14d, %r14d            # 参与过的数值个数
    xorl    %r15d, %r15d            # 连通块个数
    xorl    %eax, %eax
.Las_count:
    cmpl    %r13d, %eax
    jge     .Las_count_done
    movslq  %eax, %rcx
    cmpb    $0, (%rsi,%rcx)
    je      .Las_count_next
    incl    %r14d
    movl    (%r9,%rcx,4), %edx
    testl   %edx, %edx
    jns     .Las_count_next
    incl    %r15d
.Las_count_next:
    incl    %eax
    jmp     .Las_count
.Las_count_done:
    movl    %r14d, %eax
    subl    %r15d, %eax

    addq    $56, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  4
tmp:
    .zero   400000
parent:
    .zero   400000
used:
    .zero   100000

    .section .note.GNU-stack,"",@progbits
