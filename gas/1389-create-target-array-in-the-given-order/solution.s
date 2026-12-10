# LeetCode 1389. Create Target Array in the Given Order
# int *createTargetArray(int *nums, int numsSize, int *index, int indexSize,
#                        int *returnSize)
# 依次把 nums[i] 插入到 index[i] 位置：先把它右侧元素整体后移一位，再写入。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = index,
#                     ecx = indexSize, r8 = returnSize

    .text
    .globl  createTargetArray
    .type   createTargetArray, @function
createTargetArray:
    leaq    target_buffer(%rip), %r9
    movl    %esi, (%r8)             # returnSize = numsSize
    xorl    %r10d, %r10d            # i

.Lct_outer:
    cmpl    %esi, %r10d
    jge     .Lct_done
    movl    (%rdx,%r10,4), %r11d    # pos = index[i]
    movl    %r10d, %eax             # shift from i

.Lct_shift:
    cmpl    %r11d, %eax
    jle     .Lct_insert
    movl    -4(%r9,%rax,4), %ecx
    movl    %ecx, (%r9,%rax,4)
    decl    %eax
    jmp     .Lct_shift

.Lct_insert:
    movl    (%rdi,%r10,4), %eax
    movl    %eax, (%r9,%r11,4)
    incl    %r10d
    jmp     .Lct_outer

.Lct_done:
    movq    %r9, %rax
    ret
    .size   createTargetArray, .-createTargetArray

    .bss
    .align  4
target_buffer:
    .zero   800

    .section .note.GNU-stack,"",@progbits