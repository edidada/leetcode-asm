# LeetCode 870. Advantage Shuffle
# int *advantageCount(int *nums1, int nums1Size, int *nums2, int nums2Size,
#                     int *returnSize)
#
# 把 nums2 的下标按值排序，把 nums1 升序排序，双指针贪心分配：
# 对 nums2 中最大的未处理元素，若 nums1 当前最大值能赢就用最大值，否则用最小值（必输）。
#
# System V AMD64 ABI: rdi = nums1, esi = nums1Size, rdx = nums2,
#                     ecx = nums2Size, r8 = returnSize

    .text
# int cmp_int(const void *a, const void *b)
.Las_cmp_int:
    movl    (%rdi), %eax
    movl    (%rsi), %edx
    subl    %edx, %eax
    ret

# int cmp_idx(const void *a, const void *b) —— 按下标对应的 nums2 值比较
.Las_cmp_idx:
    movl    (%rdi), %eax
    movl    (%rsi), %edx
    movq    g_nums2(%rip), %rcx
    movslq  %eax, %rax
    movslq  %edx, %rdx
    movl    (%rcx,%rax,4), %eax
    movl    (%rcx,%rdx,4), %edx
    subl    %edx, %eax
    ret

    .globl  advantageCount
    .type   advantageCount, @function
advantageCount:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx              # nums1
    movl    %esi, %r12d             # n1
    movq    %rdx, %r13              # nums2
    movl    %ecx, %r14d             # n2
    movq    %r8, %r15               # returnSize
    movq    %rdx, g_nums2(%rip)

    # qsort(nums1, n1, 4, cmp_int)
    movq    %rbx, %rdi
    movslq  %r12d, %rsi
    movl    $4, %edx
    leaq    .Las_cmp_int(%rip), %rcx
    call    qsort@PLT

    # idx[i] = i
    leaq    idx(%rip), %rdi
    xorl    %eax, %eax
.Las_il:
    cmpl    %r14d, %eax
    jge     .Las_ild
    movl    %eax, (%rdi,%rax,4)
    incl    %eax
    jmp     .Las_il
.Las_ild:
    movslq  %r14d, %rsi
    movl    $4, %edx
    leaq    .Las_cmp_idx(%rip), %rcx
    call    qsort@PLT

    xorl    %ebp, %ebp              # lo
    movl    %r12d, %r10d
    decl    %r10d                   # hi
    movl    %r14d, %r11d
    decl    %r11d                   # k（从大到小）
.Las_k:
    testl   %r11d, %r11d
    js      .Las_kd
    leaq    idx(%rip), %r9
    movslq  %r11d, %rax
    movl    (%r9,%rax,4), %eax      # 原始下标
    movslq  %eax, %rcx
    movl    (%r13,%rcx,4), %edx     # nums2[j]
    # 若 nums1[hi] > nums2[j] 用 hi
    movslq  %r10d, %rcx
    movl    (%rbx,%rcx,4), %r8d
    cmpl    %edx, %r8d
    jle     .Las_use_lo
    leaq    out(%rip), %rdi
    movl    %r8d, (%rdi,%rax,4)
    decl    %r10d
    jmp     .Las_knext
.Las_use_lo:
    movslq  %ebp, %rcx
    movl    (%rbx,%rcx,4), %r8d
    leaq    out(%rip), %rdi
    movl    %r8d, (%rdi,%rax,4)
    incl    %ebp
.Las_knext:
    decl    %r11d
    jmp     .Las_k
.Las_kd:
    movl    %r14d, (%r15)
    leaq    out(%rip), %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   advantageCount, .-advantageCount

    .data
    .align  8
g_nums2:
    .quad   0

    .bss
    .align  4
idx:
    .zero   400000
out:
    .zero   400000

    .section .note.GNU-stack,"",@progbits