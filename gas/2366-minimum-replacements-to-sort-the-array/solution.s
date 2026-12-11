# LeetCode 2366. Minimum Replacements to Sort the Array
# long long minimumReplacement(int *nums, int numsSize)
# 从右向左贪心。维护右侧已经处理好的上界 limit（初始为最后一个元素）。
# 若 nums[i] <= limit，无需拆分；否则把它尽量均匀地分成 p = ceil(v / limit) 份，
# 需要 p - 1 次替换，拆分后最左边的份为 v / p，作为新的 limit。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

    .text
    .globl  minimumReplacement
    .type   minimumReplacement, @function
minimumReplacement:
    movl    %esi, %r11d             # n
    testl   %r11d, %r11d
    jle     .Lmr_zero
    movslq  -4(%rdi,%r11,4), %r8    # limit = 最后一个元素
    xorl    %r9d, %r9d              # operations
    leal    -2(%r11), %ecx          # i = n - 2
.Lmr_loop:
    cmpl    $0, %ecx
    jl      .Lmr_done
    movslq  (%rdi,%rcx,4), %rax     # value
    cmpq    %r8, %rax
    jle     .Lmr_no_split
    leaq    -1(%rax,%r8), %r10      # value + limit - 1
    movq    %r10, %rax
    xorl    %edx, %edx
    divq    %r8                     # rax = ceil(value / limit) = parts
    movq    %rax, %r10
    addq    %r10, %r9
    decq    %r9                     # operations += parts - 1
    movslq  (%rdi,%rcx,4), %rax
    xorl    %edx, %edx
    divq    %r10                    # 新的 limit = value / parts
    movq    %rax, %r8
    jmp     .Lmr_next
.Lmr_no_split:
    movq    %rax, %r8               # limit = value
.Lmr_next:
    decl    %ecx
    jmp     .Lmr_loop
.Lmr_done:
    movq    %r9, %rax
    ret
.Lmr_zero:
    xorl    %eax, %eax
    ret
    .size   minimumReplacement, .-minimumReplacement

    .section .note.GNU-stack,"",@progbits