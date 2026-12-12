# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2789. Largest Element in an Array after Merge Operations
    # long long maxArrayValue(int* nums, int numsSize)
    #
    # 从右往左：若左侧元素不大于当前和，就合并进来；否则重新开始。
    .text
    .globl maxArrayValue
maxArrayValue:
    movl %esi, %ecx
    decl %ecx
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %eax
    movslq %eax, %r8  # cur
    decl %ecx
.LmaxArrayValuel:
    cmpl $0, %ecx
    jl .LmaxArrayValueld
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    movslq %edx, %rdx
    cmpq %r8, %rdx
    jg .LmaxArrayValuereset
    addq %rdx, %r8
    jmp .LmaxArrayValuenx
.LmaxArrayValuereset:
    movq %rdx, %r8
.LmaxArrayValuenx:
    decl %ecx
    jmp .LmaxArrayValuel
.LmaxArrayValueld:
    movq %r8, %rax
    ret
    .section .note.GNU-stack,"",@progbits

