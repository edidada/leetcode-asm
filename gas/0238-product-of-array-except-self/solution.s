# LeetCode 238. Product of Array Except Self
# int *productExceptSelf(int *nums, int numsSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, rdx = returnSize
# 先写前缀积，再从右往左乘后缀积，全程不用除法

    .text
    .globl  productExceptSelf
    .type   productExceptSelf, @function
productExceptSelf:
    movq    %rdx, %r9               # returnSize
    movl    %esi, (%r9)
    leaq    pe_out(%rip), %r8
    movl    $1, %eax                # 前缀积
    xorl    %ecx, %ecx
.Lpe_prefix:
    cmpl    %esi, %ecx
    jge     .Lpe_prefix_done
    movl    %eax, (%r8,%rcx,4)
    imull   (%rdi,%rcx,4), %eax
    incl    %ecx
    jmp     .Lpe_prefix
.Lpe_prefix_done:
    movl    $1, %eax                # 后缀积
    movl    %esi, %ecx
    decl    %ecx
.Lpe_suffix:
    cmpl    $0, %ecx
    jl      .Lpe_done
    movl    (%r8,%rcx,4), %edx
    imull   %eax, %edx
    movl    %edx, (%r8,%rcx,4)
    imull   (%rdi,%rcx,4), %eax
    decl    %ecx
    jmp     .Lpe_suffix
.Lpe_done:
    movq    %r8, %rax
    ret
    .size   productExceptSelf, .-productExceptSelf

    .bss
    .align  4
pe_out:
    .zero   400004

    .section .note.GNU-stack,"",@progbits