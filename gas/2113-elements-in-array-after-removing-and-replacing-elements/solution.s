# LeetCode 2113. Elements in Array After Removing and Replacing Elements
# int *elementInNums(int *nums, int numsSize, int **queries, int queriesSize,
#                    int *queriesColSize, int *returnSize)
# 整个过程以 2n 为周期。t = time % (2n)：
#   t 不大于 n 为删除阶段，长度 n - t，下标 i 对应 nums[i + t]；
#   t 大于 n 为恢复阶段，长度 t - n，下标 i 对应 nums[i]。
#
# System V AMD64 ABI:
#   rdi = nums, esi = numsSize, rdx = queries, ecx = queriesSize
#   r8 = queriesColSize, r9 = returnSize

    .text
    .globl  elementInNums
    .type   elementInNums, @function
elementInNums:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # n
    movq    %rdx, %r14              # queries
    movl    %ecx, %r15d             # queriesSize
    leaq    elem_buffer(%rip), %rbx
    movl    %r15d, (%r9)            # *returnSize = queriesSize

    movl    %r13d, %ebp
    addl    %r13d, %ebp             # period = 2n
    xorl    %r8d, %r8d              # query index
.Len_q_loop:
    cmpl    %r15d, %r8d
    jge     .Len_done
    movq    (%r14,%r8,8), %r9       # queries[q]
    movl    (%r9), %eax             # time
    xorl    %edx, %edx
    divl    %ebp                    # edx = time % (2n)
    movl    %edx, %esi              # t
    movl    4(%r9), %edi            # index
    movl    $-1, %r10d

    cmpl    %r13d, %esi
    jg      .Len_restore
    # 删除阶段：len = n - t
    movl    %r13d, %ecx
    subl    %esi, %ecx
    cmpl    %ecx, %edi
    jge     .Len_store
    leal    (%rsi,%rdi), %ecx
    movl    (%r12,%rcx,4), %r10d
    jmp     .Len_store
.Len_restore:
    # 恢复阶段：len = t - n
    movl    %esi, %ecx
    subl    %r13d, %ecx
    cmpl    %ecx, %edi
    jge     .Len_store
    movl    (%r12,%rdi,4), %r10d
.Len_store:
    movl    %r10d, (%rbx,%r8,4)
    incl    %r8d
    jmp     .Len_q_loop

.Len_done:
    movq    %rbx, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   elementInNums, .-elementInNums

    .bss
    .align  4
elem_buffer:
    .zero   400020

    .section .note.GNU-stack,"",@progbits