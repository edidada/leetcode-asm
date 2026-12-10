# LeetCode 2161. Partition Array According to Given Pivot
# int *pivotArray(int *nums, int numsSize, int pivot, int *returnSize)
# 先统计小于、等于 pivot 的元素个数，再按小于、等于、大于三段填入结果，
# 每一段内部保持原数组中的相对顺序。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = pivot, rcx = returnSize

    .text
    .globl  pivotArray
    .type   pivotArray, @function
pivotArray:
    pushq   %rbx
    movq    %rcx, %rbx              # returnSize

    xorl    %r8d, %r8d              # 小于 pivot 的个数
    xorl    %r9d, %r9d              # 等于 pivot 的个数
    xorl    %eax, %eax
.Lpa_count:
    cmpl    %esi, %eax
    jge     .Lpa_place_init
    movl    (%rdi,%rax,4), %r10d
    cmpl    %edx, %r10d
    jl      .Lpa_less
    jg      .Lpa_count_next
    incl    %r9d
    jmp     .Lpa_count_next
.Lpa_less:
    incl    %r8d
.Lpa_count_next:
    incl    %eax
    jmp     .Lpa_count

.Lpa_place_init:
    leaq    pivot_result(%rip), %r11
    xorl    %eax, %eax              # i
    xorl    %r10d, %r10d            # 小于段的写指针
    leal    (%r8,%r9), %ecx         # 大于段的写指针
.Lpa_place:
    cmpl    %esi, %eax
    jge     .Lpa_done
    movl    (%rdi,%rax,4), %r9d
    cmpl    %edx, %r9d
    jl      .Lpa_put_less
    jg      .Lpa_put_greater

    # 等于 pivot
    movl    %r9d, (%r11,%r8,4)
    incl    %r8d
    jmp     .Lpa_next
.Lpa_put_less:
    movl    %r9d, (%r11,%r10,4)
    incl    %r10d
    jmp     .Lpa_next
.Lpa_put_greater:
    movl    %r9d, (%r11,%rcx,4)
    incl    %ecx
.Lpa_next:
    incl    %eax
    jmp     .Lpa_place

.Lpa_done:
    movl    %esi, (%rbx)
    movq    %r11, %rax
    popq    %rbx
    ret
    .size   pivotArray, .-pivotArray

    .bss
    .align  4
pivot_result:
    .zero   400000

    .section .note.GNU-stack,"",@progbits