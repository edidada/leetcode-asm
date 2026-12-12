# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3925. Concatenate Array With Reverse
    # int *concatWithReverse(int *nums, int numsSize, int *returnSize)
    # 长度 2n：前半段照抄，后半段按 nums[n-1-i] 倒序放置。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize
    .bss
    .balign 8
cc_out:
    .zero 200005 * 4
    .text
    .globl concatWithReverse
concatWithReverse:
    pushq %rbx
    movq %rdx, %rbx  # returnSize
    leaq cc_out(%rip), %r8
    xorl %ecx, %ecx
.LconcatWithReversecopy:
    cmpl %esi, %ecx
    jge .LconcatWithReversedone
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %r9d
    movl %r9d, (%r8,%rax,4)  # ans[i] = nums[i]
    movl %esi, %edx
    decl %edx
    subl %ecx, %edx
    addl %esi, %edx  # n - 1 - i + n
    movslq %edx, %rdx
    movl %r9d, (%r8,%rdx,4)
    incl %ecx
    jmp .LconcatWithReversecopy
.LconcatWithReversedone:
    leal (%rsi,%rsi,1), %eax
    movl %eax, (%rbx)
    movq %r8, %rax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

