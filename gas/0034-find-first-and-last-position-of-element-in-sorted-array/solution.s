# LeetCode 34. Find First and Last Position of Element in Sorted Array
# int *searchRange(int *nums, int numsSize, int target, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = n, edx = target, rcx = returnSize
# 两次二分分别求左右边界

    .text
    .globl  searchRange
    .type   searchRange, @function
searchRange:
    pushq   %rbx
    leaq    sr_res(%rip), %r11
    movl    $-1, %eax
    movl    %eax, (%r11)
    movl    %eax, 4(%r11)
    movl    $2, (%rcx)
    testl   %esi, %esi
    jz      .Lsr_out
    xorl    %r8d, %r8d              # lo
    movl    %esi, %r9d
    decl    %r9d                    # hi
    movl    $-1, %r10d              # 左边界
.Lsr_lb:
    cmpl    %r9d, %r8d
    jg      .Lsr_lb_done
    movl    %r8d, %eax
    addl    %r9d, %eax
    shrl    $1, %eax
    movl    (%rdi,%rax,4), %ecx
    cmpl    %edx, %ecx
    jl      .Lsr_lb_right
    movl    %eax, %r10d
    movl    %eax, %r9d
    decl    %r9d
    jmp     .Lsr_lb
.Lsr_lb_right:
    movl    %eax, %r8d
    incl    %r8d
    jmp     .Lsr_lb
.Lsr_lb_done:
    testl   %r10d, %r10d
    js      .Lsr_out
    movl    (%rdi,%r10,4), %eax
    cmpl    %edx, %eax
    jne     .Lsr_out
    movl    %r10d, (%r11)           # 结果 [0] = 左边界
    xorl    %r8d, %r8d
    movl    %esi, %r9d
    decl    %r9d
    movl    $-1, %ebx               # 右边界
.Lsr_ub:
    cmpl    %r9d, %r8d
    jg      .Lsr_ub_done
    movl    %r8d, %eax
    addl    %r9d, %eax
    shrl    $1, %eax
    movl    (%rdi,%rax,4), %ecx
    cmpl    %edx, %ecx
    jle     .Lsr_ub_right
    movl    %eax, %r9d
    decl    %r9d
    jmp     .Lsr_ub
.Lsr_ub_right:
    movl    %eax, %ebx
    movl    %eax, %r8d
    incl    %r8d
    jmp     .Lsr_ub
.Lsr_ub_done:
    movl    %ebx, 4(%r11)           # 结果 [1] = 右边界
.Lsr_out:
    movq    %r11, %rax
    popq    %rbx
    ret
    .size   searchRange, .-searchRange

    .bss
    .align  4
sr_res:
    .zero   8

    .section .note.GNU-stack,"",@progbits