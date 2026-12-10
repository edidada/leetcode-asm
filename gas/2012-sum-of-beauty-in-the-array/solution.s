# LeetCode 2012. Sum of Beauty in the Array
# int sumOfBeauties(int *nums, int numsSize)
# 预处理前缀最大值和后缀最小值，再按题面规则累加每个位置的 beauty。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  sumOfBeauties
    .type   sumOfBeauties, @function
sumOfBeauties:
    movslq  %esi, %rsi
    cmpl    $3, %esi
    jl      .Lsb_zero

    leaq    beauty_prefix_max(%rip), %r8
    leaq    beauty_suffix_min(%rip), %r9

    # prefix_max[i] = max(nums[0..i-1])
    movl    (%rdi), %eax
    movl    $1, %ecx
.Lsb_prefix:
    cmpl    %esi, %ecx
    jge     .Lsb_prefix_done
    movl    %eax, (%r8,%rcx,4)
    movl    (%rdi,%rcx,4), %edx
    cmpl    %eax, %edx
    jle     .Lsb_prefix_next
    movl    %edx, %eax
.Lsb_prefix_next:
    incl    %ecx
    jmp     .Lsb_prefix
.Lsb_prefix_done:

    # suffix_min[i] = min(nums[i+1..n-1])
    movl    -4(%rdi,%rsi,4), %eax
    movl    %esi, %ecx
    subl    $2, %ecx
.Lsb_suffix:
    testl   %ecx, %ecx
    js      .Lsb_suffix_done
    movl    %eax, (%r9,%rcx,4)
    movl    (%rdi,%rcx,4), %edx
    cmpl    %eax, %edx
    jge     .Lsb_suffix_next
    movl    %edx, %eax
.Lsb_suffix_next:
    decl    %ecx
    jmp     .Lsb_suffix
.Lsb_suffix_done:

    xorl    %r10d, %r10d            # sum
    movl    $1, %ecx
.Lsb_scan:
    leal    -1(%rsi), %edx
    cmpl    %edx, %ecx
    jge     .Lsb_done
    movl    (%rdi,%rcx,4), %eax

    # beauty 2：大于左侧所有元素，且小于右侧所有元素
    cmpl    (%r8,%rcx,4), %eax
    jle     .Lsb_local_check
    cmpl    (%r9,%rcx,4), %eax
    jge     .Lsb_local_check
    addl    $2, %r10d
    jmp     .Lsb_scan_next

    # beauty 1：仅满足局部严格递增
.Lsb_local_check:
    movl    -4(%rdi,%rcx,4), %edx
    cmpl    %eax, %edx
    jge     .Lsb_scan_next
    movl    4(%rdi,%rcx,4), %edx
    cmpl    %edx, %eax
    jge     .Lsb_scan_next
    incl    %r10d

.Lsb_scan_next:
    incl    %ecx
    jmp     .Lsb_scan
.Lsb_done:
    movl    %r10d, %eax
    ret
.Lsb_zero:
    xorl    %eax, %eax
    ret
    .size   sumOfBeauties, .-sumOfBeauties

    .bss
    .align  4
beauty_prefix_max:
    .zero   400000
beauty_suffix_min:
    .zero   400000

    .section .note.GNU-stack,"",@progbits