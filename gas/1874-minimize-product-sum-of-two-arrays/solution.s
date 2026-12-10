# LeetCode 1874. Minimize Product Sum of Two Arrays
# int minProductSum(int *nums1, int *nums2, int n)
# 将 nums1 升序排序、nums2 降序排序后求点积（由排序不等式最小）。
# 内部使用堆排序，避免 O(n^2) 的插入排序。
#
# System V AMD64 ABI: rdi = nums1, rsi = nums2, edx = n, 返回值 eax

    .text
    .globl  minProductSum
    .type   minProductSum, @function
minProductSum:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movq    %rdi, %r12              # nums1
    movq    %rsi, %r13              # nums2
    movl    %edx, %r14d             # n

    movq    %r12, %rdi
    movl    %r14d, %esi
    call    .Lhs_sort
    movq    %r13, %rdi
    movl    %r14d, %esi
    call    .Lhs_sort

    xorl    %ebx, %ebx              # 点积
    xorl    %ecx, %ecx
.Lps_loop:
    cmpl    %r14d, %ecx
    jge     .Lps_done
    movl    (%r12,%rcx,4), %eax
    leal    -1(%r14), %edx
    subl    %ecx, %edx
    imull   (%r13,%rdx,4), %eax
    addl    %eax, %ebx
    incl    %ecx
    jmp     .Lps_loop

.Lps_done:
    movl    %ebx, %eax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minProductSum, .-minProductSum

# heapsort: rdi = int 数组, esi = 长度
.Lhs_sort:
    cmpl    $1, %esi
    jle     .Lhs_ret
    movl    %esi, %r8d
    sarl    $1, %r8d
    decl    %r8d
.Lhs_build:
    testl   %r8d, %r8d
    js      .Lhs_built
    movl    %r8d, %r9d
    movl    %esi, %r10d
    call    .Lhs_sift
    decl    %r8d
    jmp     .Lhs_build
.Lhs_built:
    movl    %esi, %r8d
    decl    %r8d
.Lhs_extract:
    testl   %r8d, %r8d
    jle     .Lhs_ret
    movl    (%rdi), %eax
    movl    (%rdi,%r8,4), %ecx
    movl    %ecx, (%rdi)
    movl    %eax, (%rdi,%r8,4)
    xorl    %r9d, %r9d
    movl    %r8d, %r10d
    call    .Lhs_sift
    decl    %r8d
    jmp     .Lhs_extract
.Lhs_ret:
    ret

# 下沉：r9d = 根, r10d = 元素个数
.Lhs_sift:
    leal    1(%r9,%r9), %eax
.Lhs_sift_loop:
    cmpl    %r10d, %eax
    jge     .Lhs_sift_done
    leal    1(%rax), %ecx
    cmpl    %r10d, %ecx
    jge     .Lhs_no_right
    movl    (%rdi,%rax,4), %edx
    cmpl    (%rdi,%rcx,4), %edx
    jge     .Lhs_no_right
    movl    %ecx, %eax
.Lhs_no_right:
    movl    (%rdi,%r9,4), %edx
    cmpl    (%rdi,%rax,4), %edx
    jge     .Lhs_sift_done
    movl    (%rdi,%rax,4), %r11d
    movl    %r11d, (%rdi,%r9,4)
    movl    %edx, (%rdi,%rax,4)
    movl    %eax, %r9d
    leal    1(%r9,%r9), %eax
    jmp     .Lhs_sift_loop
.Lhs_sift_done:
    ret

    .section .note.GNU-stack,"",@progbits