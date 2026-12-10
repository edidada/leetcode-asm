# LeetCode 1674. Minimum Moves to Make Array Complementary
# int minMoves(int *nums, int numsSize, int limit)
# 首尾配对，每对 (a, b) 的目标和 s：
#   s == a+b           -> 0 次
#   a+1 <= s <= b+limit -> 1 次
#   其它               -> 2 次
# 用差分数组统计每个目标和需要的修改次数，取最小值。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = limit

    .text
    .globl  minMoves
    .type   minMoves, @function
minMoves:
    movq    %rdi, %r9               # nums
    movl    %esi, %r10d             # n
    movl    %edx, %r11d             # limit
    leaq    mm_diff(%rip), %r8

    # 清零差分数组 [0, 2*limit+1]
    movq    %r8, %rdi
    xorl    %eax, %eax
    leal    2(%r11,%r11), %ecx
    cld
    rep stosl

    xorl    %ecx, %ecx
.Lmm_pair:
    leal    (%rcx,%rcx), %eax
    cmpl    %r10d, %eax
    jge     .Lmm_prefix

    movl    %r10d, %eax
    decl    %eax
    subl    %ecx, %eax              # j = n-1-i
    movl    (%r9,%rcx,4), %esi      # x
    movl    (%r9,%rax,4), %edx      # y

    cmpl    %edx, %esi
    jle     .Lmm_ordered
    xchgl   %edx, %esi
.Lmm_ordered:
    # a = esi, b = edx
    addl    $2, 8(%r8)              # s = 2 起默认需要 2 次

    leal    1(%rsi), %eax
    subl    $1, (%r8,%rax,4)        # a+1 起变为 1 次

    leal    (%rsi,%rdx), %eax
    subl    $1, (%r8,%rax,4)        # a+b 处变为 0 次
    incl    %eax
    addl    $1, (%r8,%rax,4)        # a+b+1 起变回 1 次

    leal    (%rdx,%r11), %eax
    incl    %eax
    addl    $1, (%r8,%rax,4)        # b+limit+1 起变为 2 次

    incl    %ecx
    jmp     .Lmm_pair

.Lmm_prefix:
    leal    (%r11,%r11), %esi       # 最大目标和
    xorl    %edx, %edx              # 当前代价
    movl    $2, %ecx
    movl    $0x7fffffff, %edi       # best
.Lmm_sum_loop:
    cmpl    %esi, %ecx
    jg      .Lmm_done
    addl    (%r8,%rcx,4), %edx
    cmpl    %edi, %edx
    jge     .Lmm_skip
    movl    %edx, %edi
.Lmm_skip:
    incl    %ecx
    jmp     .Lmm_sum_loop

.Lmm_done:
    movl    %edi, %eax
    ret
    .size   minMoves, .-minMoves

    .bss
    .align  4
mm_diff:
    .zero   800020

    .section .note.GNU-stack,"",@progbits