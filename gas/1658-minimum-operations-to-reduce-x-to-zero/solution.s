# LeetCode 1658. Minimum Operations to Reduce X to Zero
# int minOperationsX(int *nums, int numsSize, int x)
# 每次只能从两端删除，等价于在数组中保留一段连续子数组，使其和为 total - x。
# 用滑动窗口求这段子数组的最大长度，答案即 n - 最大长度。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = x, 返回值 eax

    .text
    .globl  minOperationsX
    .type   minOperationsX, @function
minOperationsX:
    movslq  %edx, %r8               # x
    xorl    %eax, %eax              # total
    xorl    %ecx, %ecx
.Lmx_total:
    cmpl    %esi, %ecx
    jge     .Lmx_total_done
    movslq  (%rdi,%rcx,4), %r9
    addq    %r9, %rax
    incl    %ecx
    jmp     .Lmx_total

.Lmx_total_done:
    cmpq    %r8, %rax
    jl      .Lmx_not_found          # 全部删除也不够
    subq    %r8, %rax               # target = total - x

    xorl    %r8d, %r8d              # left = 0
    xorl    %r9d, %r9d              # right = 0
    xorl    %r10d, %r10d            # 当前窗口和
    movl    $-1, %r11d              # 最长窗口长度

.Lmx_loop:
    cmpl    %esi, %r9d
    jge     .Lmx_endloop
    movslq  (%rdi,%r9,4), %rcx
    addq    %rcx, %r10

.Lmx_shrink:
    cmpq    %rax, %r10
    jle     .Lmx_after_shrink
    movslq  (%rdi,%r8,4), %rcx
    subq    %rcx, %r10
    incl    %r8d
    jmp     .Lmx_shrink

.Lmx_after_shrink:
    cmpq    %rax, %r10
    jne     .Lmx_next
    movl    %r9d, %ecx
    subl    %r8d, %ecx
    incl    %ecx                    # 窗口长度
    cmpl    %r11d, %ecx
    jle     .Lmx_next
    movl    %ecx, %r11d

.Lmx_next:
    incl    %r9d
    jmp     .Lmx_loop

.Lmx_endloop:
    cmpl    $-1, %r11d
    je      .Lmx_not_found
    movl    %esi, %eax
    subl    %r11d, %eax
    ret

.Lmx_not_found:
    movl    $-1, %eax
    ret
    .size   minOperationsX, .-minOperationsX

    .section .note.GNU-stack,"",@progbits