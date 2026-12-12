# LeetCode 4128. Weighted Range Sum Queries
# long long *rangeWeightedSum(int *nums, int n, int **queries, int queriesSize,
#                             int *queriesColSize, int *returnSize)
#
# 把加权和拆开：
#   sum_{i=l..r} (i-l+1) * nums[i]
#     = sum_{i=l..r} (i+1) * nums[i] - l * sum_{i=l..r} nums[i]
# 于是只需要两棵 1 基下标的树状数组：
#   fw1 维护 nums[i]，fw2 维护 (i+1) * nums[i]，
# 单点修改 + 前缀和查询都是 O(log n)。
#
# System V AMD64 ABI: rdi = nums, esi = n, rdx = queries,
#                     ecx = queriesSize, r8 = queriesColSize, r9 = returnSize
# GAS (AT&T syntax)

    .text

# long long fw_sum(long long *t, int i) —— 前 i 项前缀和（1 基）
.Las_fw_sum:
    xorl    %eax, %eax
.Las_fw_sum_loop:
    testl   %esi, %esi
    jle     .Las_fw_sum_done
    movslq  %esi, %rcx
    addq    (%rdi,%rcx,8), %rax
    movl    %esi, %edx
    negl    %edx
    andl    %esi, %edx
    subl    %edx, %esi
    jmp     .Las_fw_sum_loop
.Las_fw_sum_done:
    ret

# void fw_add(long long *t, int n, int i, long long v) —— 位置 i 加上 v
.Las_fw_add:
.Las_fw_add_loop:
    cmpl    %esi, %edx
    jg      .Las_fw_add_done
    movslq  %edx, %r8
    addq    %rcx, (%rdi,%r8,8)
    movl    %edx, %r9d
    negl    %r9d
    andl    %edx, %r9d
    addl    %r9d, %edx
    jmp     .Las_fw_add_loop
.Las_fw_add_done:
    ret

    .globl  rangeWeightedSum
    .type   rangeWeightedSum, @function
rangeWeightedSum:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $56, %rsp
    # 0(%rsp) = idx, 8(%rsp) = delta, 16(%rsp) = l, 24(%rsp) = r,
    # 32(%rsp) = s1, 40(%rsp) = s2

    movq    %rdi, %rbx              # nums
    movl    %esi, %r12d             # n
    movq    %rdx, %r13              # queries
    movl    %ecx, %r14d             # queriesSize
    movq    %r9, %r15               # returnSize

    # ---- 清空树状数组：调用间共享 .bss，必须先清零前 n+1 项 ----
    leaq    fw1(%rip), %rdi
    xorl    %eax, %eax
    movl    %r12d, %ecx
    incl    %ecx
    rep stosq
    leaq    fw2(%rip), %rdi
    movl    %r12d, %ecx
    incl    %ecx
    rep stosq

    # ---- 建树 ----
    xorl    %ebp, %ebp
.Las_build:
    cmpl    %r12d, %ebp
    jge     .Las_build_done
    movslq  %ebp, %rax
    movslq  (%rbx,%rax,4), %rcx     # v
    leaq    fw1(%rip), %rdi
    movl    %r12d, %esi
    leal    1(%rbp), %edx
    call    .Las_fw_add

    movslq  %ebp, %rax
    movslq  (%rbx,%rax,4), %rcx     # v
    leaq    1(%rbp), %r8
    imulq   %r8, %rcx               # v * (i+1)
    leaq    fw2(%rip), %rdi
    movl    %r12d, %esi
    leal    1(%rbp), %edx
    call    .Las_fw_add

    incl    %ebp
    jmp     .Las_build
.Las_build_done:

    # ---- 处理查询 ----
    xorl    %ebp, %ebp              # 查询下标
    xorl    %r10d, %r10d            # 结果个数
.Las_process:
    cmpl    %r14d, %ebp
    jge     .Las_process_done
    movslq  %ebp, %rax
    movq    (%r13,%rax,8), %r11     # 当前查询行

    cmpl    $1, (%r11)
    jne     .Las_query

    # ---- 类型 1：单点修改 ----
    movl    4(%r11), %eax           # idx
    movl    %eax, (%rsp)
    movslq  %eax, %rcx
    movslq  (%rbx,%rcx,4), %rsi     # 旧值
    movl    8(%r11), %edx           # 新值
    movslq  %edx, %rdx
    movl    %edx, (%rbx,%rcx,4)
    subq    %rsi, %rdx              # 增量
    movq    %rdx, 8(%rsp)

    leaq    fw1(%rip), %rdi
    movl    %r12d, %esi
    movl    (%rsp), %edx
    incl    %edx
    movq    8(%rsp), %rcx
    call    .Las_fw_add

    leaq    fw2(%rip), %rdi
    movl    %r12d, %esi
    movl    (%rsp), %edx
    incl    %edx
    movq    8(%rsp), %rcx
    movslq  %edx, %rax
    imulq   %rax, %rcx              # 增量 * (idx+1)
    call    .Las_fw_add
    jmp     .Las_next

.Las_query:
    # ---- 类型 2：加权区间和 ----
    movl    4(%r11), %eax           # l
    movl    %eax, 16(%rsp)
    movl    8(%r11), %ecx           # r
    movl    %ecx, 24(%rsp)

    leaq    fw1(%rip), %rdi
    leal    1(%rcx), %esi
    call    .Las_fw_sum
    movq    %rax, 32(%rsp)

    leaq    fw1(%rip), %rdi
    movl    16(%rsp), %esi
    call    .Las_fw_sum
    movq    32(%rsp), %rdx
    subq    %rax, %rdx
    movq    %rdx, 32(%rsp)          # s1

    leaq    fw2(%rip), %rdi
    movl    24(%rsp), %esi
    incl    %esi
    call    .Las_fw_sum
    movq    %rax, 40(%rsp)

    leaq    fw2(%rip), %rdi
    movl    16(%rsp), %esi
    call    .Las_fw_sum
    movq    40(%rsp), %rdx
    subq    %rax, %rdx              # s2
    movslq  16(%rsp), %rcx
    imulq   32(%rsp), %rcx          # l * s1
    subq    %rcx, %rdx              # s2 - l * s1

    movslq  %r10d, %rax
    leaq    out(%rip), %rcx
    movq    %rdx, (%rcx,%rax,8)
    incl    %r10d

.Las_next:
    incl    %ebp
    jmp     .Las_process
.Las_process_done:

    movl    %r10d, (%r15)
    leaq    out(%rip), %rax

    addq    $56, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  8
fw1:
    .zero   800016
fw2:
    .zero   800016
out:
    .zero   800000

    .section .note.GNU-stack,"",@progbits
