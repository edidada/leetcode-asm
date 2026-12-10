# LeetCode 1906. Minimum Absolute Difference Queries
# int *minDifference(int *nums, int numsSize, int **queries, int queriesSize,
#                    int *queriesColSize, int *returnSize)
# 值域为 1..100。预处理每个取值的前缀出现次数，查询 [l, r] 时对
# 1..100 扫描，利用前缀差判断该值是否出现，并计算相邻出现值的最小间隔。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = queries,
#                     ecx = queriesSize, r8 = queriesColSize,
#                     r9 = returnSize, 返回值 rax

    .text
    .globl  minDifference
    .type   minDifference, @function
minDifference:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # nums
    movl    %esi, %ebp              # n
    movq    %rdx, %r14              # queries
    movl    %ecx, %r15d             # queriesSize
    movq    %r9, mq_returnsize(%rip)

    leaq    mq_prefix(%rip), %r12
    movl    %ebp, %eax
    incl    %eax
    shll    $2, %eax
    movl    %eax, %r13d             # 每个取值一行，行跨度（字节）

    # 对每个取值 v = 1..100 建立前缀计数
    movl    $1, %r8d
.Lmq_vloop:
    cmpl    $100, %r8d
    jg      .Lmq_queries
    movl    %r8d, %eax
    decl    %eax
    imull   %r13d, %eax
    leaq    (%r12,%rax), %rdx       # 第 v 行起点
    movl    $0, (%rdx)
    xorl    %r10d, %r10d            # 累计次数
    xorl    %r9d, %r9d              # i
.Lmq_iloop:
    cmpl    %ebp, %r9d
    jge     .Lmq_vnext
    movl    (%rbx,%r9,4), %eax
    cmpl    %r8d, %eax
    jne     .Lmq_not_v
    incl    %r10d
.Lmq_not_v:
    movl    %r10d, 4(%rdx,%r9,4)
    incl    %r9d
    jmp     .Lmq_iloop
.Lmq_vnext:
    incl    %r8d
    jmp     .Lmq_vloop

.Lmq_queries:
    xorl    %r11d, %r11d            # 查询下标
.Lmq_qloop:
    cmpl    %r15d, %r11d
    jge     .Lmq_done
    movq    (%r14,%r11,8), %rax
    movl    (%rax), %r8d            # l
    movl    4(%rax), %r9d           # r

    movl    $-1, %esi               # 上一个出现的值
    movl    $101, %edi              # 最小间隔
    xorl    %ecx, %ecx              # v - 1
.Lmq_vinner:
    cmpl    $100, %ecx
    jge     .Lmq_qdone
    movl    %ecx, %eax
    imull   %r13d, %eax
    leaq    (%r12,%rax), %rdx
    movl    4(%rdx,%r9,4), %eax
    subl    (%rdx,%r8,4), %eax
    testl   %eax, %eax
    jle     .Lmq_vnext2

    leal    1(%rcx), %eax           # 当前值 v
    testl   %esi, %esi
    js      .Lmq_set_last
    movl    %eax, %edx
    subl    %esi, %edx
    cmpl    %edi, %edx
    jge     .Lmq_set_last
    movl    %edx, %edi
.Lmq_set_last:
    movl    %eax, %esi
.Lmq_vnext2:
    incl    %ecx
    jmp     .Lmq_vinner

.Lmq_qdone:
    cmpl    $101, %edi
    jne     .Lmq_store
    movl    $-1, %edi
.Lmq_store:
    leaq    mq_result(%rip), %rax
    movl    %edi, (%rax,%r11,4)
    incl    %r11d
    jmp     .Lmq_qloop

.Lmq_done:
    movq    mq_returnsize(%rip), %rax
    movl    %r15d, (%rax)
    leaq    mq_result(%rip), %rax

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minDifference, .-minDifference

    .bss
    .align  8
mq_returnsize:
    .zero   8
    .align  4
mq_prefix:
    .zero   40000400
mq_result:
    .zero   400004

    .section .note.GNU-stack,"",@progbits