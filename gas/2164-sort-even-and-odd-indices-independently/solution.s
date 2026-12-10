# LeetCode 2164. Sort Even and Odd Indices Independently
# int *sortEvenOdd(int *nums, int numsSize, int *returnSize)
# 先把数组复制到静态缓冲区，再分别对偶数下标做升序选择排序、
# 对奇数下标做降序选择排序，元素仍留在原下标位置。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  sortEvenOdd
    .type   sortEvenOdd, @function
sortEvenOdd:
    leaq    sort_even_odd_buffer(%rip), %r8
    movq    %rdx, %r10              # returnSize 指针

    xorl    %ecx, %ecx
.Lse_copy:
    cmpl    %esi, %ecx
    jge     .Lse_even_start
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lse_copy

.Lse_even_start:
    xorl    %ecx, %ecx              # 偶数下标，升序
.Lse_even_i:
    cmpl    %esi, %ecx
    jge     .Lse_odd_start
    leal    2(%rcx), %r11d
.Lse_even_j:
    cmpl    %esi, %r11d
    jge     .Lse_even_next
    movl    (%r8,%rcx,4), %eax
    cmpl    (%r8,%r11,4), %eax
    jle     .Lse_even_j_next
    movl    (%r8,%r11,4), %edx
    movl    %edx, (%r8,%rcx,4)
    movl    %eax, (%r8,%r11,4)
.Lse_even_j_next:
    addl    $2, %r11d
    jmp     .Lse_even_j
.Lse_even_next:
    addl    $2, %ecx
    jmp     .Lse_even_i

.Lse_odd_start:
    movl    $1, %ecx                # 奇数下标，降序
.Lse_odd_i:
    cmpl    %esi, %ecx
    jge     .Lse_done
    leal    2(%rcx), %r11d
.Lse_odd_j:
    cmpl    %esi, %r11d
    jge     .Lse_odd_next
    movl    (%r8,%rcx,4), %eax
    cmpl    (%r8,%r11,4), %eax
    jge     .Lse_odd_j_next
    movl    (%r8,%r11,4), %edx
    movl    %edx, (%r8,%rcx,4)
    movl    %eax, (%r8,%r11,4)
.Lse_odd_j_next:
    addl    $2, %r11d
    jmp     .Lse_odd_j
.Lse_odd_next:
    addl    $2, %ecx
    jmp     .Lse_odd_i

.Lse_done:
    movl    %esi, (%r10)
    movq    %r8, %rax
    ret
    .size   sortEvenOdd, .-sortEvenOdd

    .bss
    .align  4
sort_even_odd_buffer:
    .zero   80000

    .section .note.GNU-stack,"",@progbits