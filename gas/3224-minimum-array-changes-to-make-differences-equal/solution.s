# LeetCode 3224. Minimum Array Changes to Make Differences Equal
# int minChanges(int *nums, int numsSize, int k)
# 考虑对称对 (nums[i], nums[n-1-i])，i = 0 .. n/2-1。
# 对目标差值 x：
#   原差值等于 x          -> 0 次修改
#   x <= max(max, k-min)  -> 1 次修改
#   否则                   -> 2 次修改
# 用差分数组统计每个 x 可做到的「最多 1 次修改」的对数，再叠加差值恰好为 x 的对数，
# 最大化不变/少改的对数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

    .text
    .globl  minChanges
    .type   minChanges, @function
minChanges:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # nums
    movl    %edx, %r12d             # k
    movl    %esi, %r13d
    shrl    $1, %r13d               # 对数
    testl   %esi, %esi
    jle     .Lmc_zero

    leaq    mch_diff(%rip), %r8
    leaq    mch_eq(%rip), %r9
    movl    %r12d, %ecx
    addl    $2, %ecx
    movq    %r8, %rdi
    xorl    %eax, %eax
    cld
    rep stosl
    movl    %r12d, %ecx
    addl    $2, %ecx
    movq    %r9, %rdi
    xorl    %eax, %eax
    rep stosl

    xorl    %r14d, %r14d            # 下标 i
.Lmc_pair:
    movl    %esi, %eax
    shrl    $1, %eax
    cmpl    %eax, %r14d
    jge     .Lmc_scan_init
    movl    (%rbx,%r14,4), %r10d    # a = nums[i]
    movl    %esi, %eax
    subl    %r14d, %eax
    decl    %eax
    movl    (%rbx,%rax,4), %r11d    # b = nums[n-1-i]

    movl    %r10d, %eax
    subl    %r11d, %eax
    movl    %eax, %edx
    sarl    $31, %edx
    xorl    %edx, %eax
    subl    %edx, %eax              # d = |a-b|
    incl    (%r9,%rax,4)

    movl    %r10d, %ecx
    cmpl    %r11d, %ecx
    cmovll  %r11d, %ecx             # max(a,b)
    movl    %r10d, %edx
    cmpl    %r11d, %edx
    cmovgl  %r11d, %edx             # min(a,b)

    movl    %r12d, %eax
    subl    %edx, %eax              # k - min
    cmpl    %ecx, %eax
    cmovll  %ecx, %eax              # cap = max(max, k-min)
    cmpl    %r12d, %eax
    jle     .Lmc_cap_ok
    movl    %r12d, %eax
.Lmc_cap_ok:
    incl    (%r8)                   # [0, cap] 全部 +1
    movl    %eax, %edx
    incl    %edx
    cmpl    %r12d, %edx
    jg      .Lmc_no_dec
    decl    (%r8,%rdx,4)
.Lmc_no_dec:
    incl    %r14d
    jmp     .Lmc_pair

.Lmc_scan_init:
    xorl    %ecx, %ecx              # x
    xorl    %eax, %eax              # 前缀「最多 1 次修改」的对数
    xorl    %r15d, %r15d            # 最佳覆盖对数
.Lmc_scan:
    cmpl    %r12d, %ecx
    jg      .Lmc_fin
    addl    (%r8,%rcx,4), %eax
    movl    %eax, %edx
    addl    (%r9,%rcx,4), %edx
    cmpl    %r15d, %edx
    cmovgl  %edx, %r15d
    incl    %ecx
    jmp     .Lmc_scan
.Lmc_fin:
    movl    %r13d, %eax
    addl    %eax, %eax
    subl    %r15d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
.Lmc_zero:
    xorl    %eax, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minChanges, .-minChanges

    .bss
    .align  8
mch_diff:
    .zero   400020
mch_eq:
    .zero   400020

    .section .note.GNU-stack,"",@progbits