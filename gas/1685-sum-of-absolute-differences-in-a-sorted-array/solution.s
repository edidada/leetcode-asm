# LeetCode 1685. Sum of Absolute Differences in a Sorted Array
# int *getSumAbsoluteDifferences(int *nums, int numsSize, int *returnSize)
# 对每个 i，利用前缀和把绝对值和拆成左右两部分：
#   left  = nums[i] * i - prefix
#   right = (total - prefix - nums[i]) - nums[i] * (n - 1 - i)
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  getSumAbsoluteDifferences
    .type   getSumAbsoluteDifferences, @function
getSumAbsoluteDifferences:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    leaq    abs_diff_buf(%rip), %r8
    movl    %esi, (%rdx)            # returnSize = n

    # 总和
    xorl    %r12d, %r12d
    xorl    %ecx, %ecx
.Lad_total:
    cmpl    %esi, %ecx
    jge     .Lad_total_done
    movslq  (%rdi,%rcx,4), %rax
    addq    %rax, %r12
    incl    %ecx
    jmp     .Lad_total

.Lad_total_done:
    xorl    %r9d, %r9d              # prefix
    xorl    %ecx, %ecx              # i

.Lad_loop:
    cmpl    %esi, %ecx
    jge     .Lad_done

    movslq  (%rdi,%rcx,4), %r13     # nums[i]

    # 左侧贡献：nums[i] * i - prefix
    movq    %r13, %r11
    imulq   %rcx, %r11
    subq    %r9, %r11

    # 右侧元素和：total - prefix - nums[i]
    movq    %r12, %rax
    subq    %r9, %rax
    subq    %r13, %rax

    # 右侧贡献：sumRight - nums[i] * (n - 1 - i)
    movl    %esi, %ebx
    decl    %ebx
    subl    %ecx, %ebx              # n - 1 - i
    imulq   %r13, %rbx
    subq    %rbx, %rax

    addq    %rax, %r11
    movl    %r11d, (%r8,%rcx,4)

    addq    %r13, %r9               # prefix += nums[i]
    incl    %ecx
    jmp     .Lad_loop

.Lad_done:
    movq    %r8, %rax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   getSumAbsoluteDifferences, .-getSumAbsoluteDifferences

    .bss
    .align  4
abs_diff_buf:
    .zero   400000

    .section .note.GNU-stack,"",@progbits