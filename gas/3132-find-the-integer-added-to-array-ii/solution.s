# LeetCode 3132. Find the Integer Added to Array II
# int minimumAddedInteger(int *nums1, int nums1Size, int *nums2, int nums2Size)
# 两个数组排序。删除两个元素后，nums2[0] 只能与 nums1[0..2] 之一对应，
# 因此枚举 3 个候选 x = nums2[0] - nums1[i]，用双指针验证，
# 取最小的合法 x。
#
# System V AMD64 ABI: rdi = nums1, esi = n1, rdx = nums2, ecx = n2

    .text
    .globl  minimumAddedInteger
    .type   minimumAddedInteger, @function
minimumAddedInteger:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12              # nums1
    movl    %esi, %r13d             # n1
    movq    %rdx, %r14              # nums2
    movl    %ecx, %r15d             # n2
    movq    %r12, %rdi
    movl    %r13d, %esi
    call    .Lsort_ints
    movq    %r14, %rdi
    movl    %r15d, %esi
    call    .Lsort_ints
    movl    $0x7fffffff, %ebx       # best
    movl    $2, %ebp                # i = 2, 1, 0
.Lmai_try:
    cmpl    $0, %ebp
    jl      .Lmai_finish
    cmpl    %r13d, %ebp
    jge     .Lmai_try_next
    movl    (%r14), %r11d
    subl    (%r12,%rbp,4), %r11d    # x = nums2[0] - nums1[i]
    xorl    %r8d, %r8d              # j: nums2 下标
    xorl    %r9d, %r9d              # k: nums1 下标
    xorl    %r10d, %r10d            # 已删除元素数
.Lmai_check:
    cmpl    %r15d, %r8d
    jge     .Lmai_valid
    cmpl    %r13d, %r9d
    jge     .Lmai_invalid
    movl    (%r12,%r9,4), %eax
    addl    %r11d, %eax
    cmpl    (%r14,%r8,4), %eax
    jne     .Lmai_skip
    incl    %r8d
    incl    %r9d
    jmp     .Lmai_check
.Lmai_skip:
    incl    %r9d
    incl    %r10d
    cmpl    $2, %r10d
    jle     .Lmai_check
    jmp     .Lmai_invalid
.Lmai_valid:
    cmpl    %ebx, %r11d
    jge     .Lmai_try_next
    movl    %r11d, %ebx
    jmp     .Lmai_try_next
.Lmai_invalid:
.Lmai_try_next:
    decl    %ebp
    jmp     .Lmai_try
.Lmai_finish:
    movl    %ebx, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minimumAddedInteger, .-minimumAddedInteger

# 插入排序，rdi = 数组，esi = 元素个数。
.Lsort_ints:
    movl    $1, %ecx
.Lsi_outer:
    cmpl    %esi, %ecx
    jge     .Lsi_done
    movl    (%rdi,%rcx,4), %eax
    movl    %ecx, %edx
    decl    %edx
.Lsi_inner:
    cmpl    $0, %edx
    jl      .Lsi_place
    cmpl    %eax, (%rdi,%rdx,4)
    jle     .Lsi_place
    movl    (%rdi,%rdx,4), %r8d
    movl    %r8d, 4(%rdi,%rdx,4)
    decl    %edx
    jmp     .Lsi_inner
.Lsi_place:
    movslq  %edx, %rdx              # edx 可能为 -1，需符号扩展
    movl    %eax, 4(%rdi,%rdx,4)
    incl    %ecx
    jmp     .Lsi_outer
.Lsi_done:
    ret

    .section .note.GNU-stack,"",@progbits