# LeetCode 1802. Maximum Value at a Given Index in a Bounded Array
# int maxValue(int n, int index, int maxSum)
# 二分答案 v，检查以 v 为峰值时能构造出的最小总和是否不超过 maxSum。
# 单侧 len 个元素的最小和为 v-1, v-2, ... 并截断到 1。
#
# System V AMD64 ABI: edi = n, esi = index, edx = maxSum

    .text
    .globl  maxValue
    .type   maxValue, @function
maxValue:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movl    %edi, %r12d             # n
    movl    %esi, %r13d             # index
    movl    %edx, %r14d             # maxSum
    movl    $1, %ebx                # lo = 1
    movl    %edx, %r15d             # hi = maxSum

.Lmv_loop:
    cmpl    %r15d, %ebx
    jge     .Lmv_done
    leal    (%rbx,%r15), %eax
    incl    %eax
    shrl    $1, %eax                # mid = (lo + hi + 1) / 2
    movl    %eax, %ebp

    movl    %r13d, %edi             # 左侧长度
    movl    %ebp, %esi
    call    .Lsum_side
    movq    %rax, %r10

    movl    %r12d, %edi
    subl    %r13d, %edi
    decl    %edi                    # 右侧长度 = n - index - 1
    movl    %ebp, %esi
    call    .Lsum_side

    addq    %r10, %rax
    movl    %ebp, %edx
    addq    %rdx, %rax              # 总和 = 左 + 峰值 + 右
    cmpq    %r14, %rax
    jle     .Lmv_feasible
    leal    -1(%rbp), %r15d
    jmp     .Lmv_loop

.Lmv_feasible:
    movl    %ebp, %ebx
    jmp     .Lmv_loop

.Lmv_done:
    movl    %ebx, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maxValue, .-maxValue

# long sum_side(int len, int peak)
# 峰值两侧某一侧 len 个元素的最小总和（元素不小于 1）。
# edi = len, esi = peak, 返回值 rax
.Lsum_side:
    movl    %esi, %r8d
    decl    %r8d                    # k = peak - 1，相邻元素最大可取 k
    cmpl    %r8d, %edi
    jg      .Lss_short
    # len 不大于 k: 求和 (peak-len) .. (peak-1)
    leal    (%rsi,%rsi), %eax
    subl    %edi, %eax
    decl    %eax                    # 2*peak - len - 1
    movl    %edi, %ecx
    imulq   %rcx, %rax
    shrq    $1, %rax
    ret

.Lss_short:
    # len 大于 k: k 项递减到 1，其余全是 1
    movl    %esi, %eax
    decl    %eax
    imulq   %rsi, %rax              # (peak-1) * peak
    shrq    $1, %rax
    movl    %edi, %ecx
    subl    %esi, %ecx
    incl    %ecx                    # len - peak + 1
    addq    %rcx, %rax
    ret

    .section .note.GNU-stack,"",@progbits