# LeetCode 976. Largest Perimeter Triangle
# int largestPerimeter(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# 升序排序后从末尾枚举三元组，第一个满足两边之和大于第三边者即最大周长

    .text
    .globl  largestPerimeter
    .type   largestPerimeter, @function
largestPerimeter:
    subq    $8, %rsp
    call    .Lsort_int
    addq    $8, %rsp
    movl    %esi, %ecx
    decl    %ecx
.Llp2_loop:
    cmpl    $2, %ecx
    jl      .Llp2_none
    movl    (%rdi,%rcx,4), %eax
    movl    -4(%rdi,%rcx,4), %edx
    movl    -8(%rdi,%rcx,4), %r9d
    movl    %edx, %r10d
    addl    %r9d, %r10d
    cmpl    %eax, %r10d
    jg      .Llp2_found
    decl    %ecx
    jmp     .Llp2_loop
.Llp2_found:
    addl    %edx, %eax
    addl    %r9d, %eax
    ret
.Llp2_none:
    xorl    %eax, %eax
    ret
    .size   largestPerimeter, .-largestPerimeter

# 插入排序：%rdi = 数组，%esi = 长度
.Lsort_int:
    movl    $1, %ecx
.Lsi4_outer:
    cmpl    %esi, %ecx
    jge     .Lsi4_done
    movl    (%rdi,%rcx,4), %eax
    movl    %ecx, %edx
    decl    %edx
.Lsi4_inner:
    cmpl    $0, %edx
    jl      .Lsi4_place
    movl    (%rdi,%rdx,4), %r8d
    cmpl    %eax, %r8d
    jle     .Lsi4_place
    movl    %r8d, 4(%rdi,%rdx,4)
    decl    %edx
    jmp     .Lsi4_inner
.Lsi4_place:
    movl    %edx, %r9d
    incl    %r9d
    movl    %eax, (%rdi,%r9,4)
    incl    %ecx
    jmp     .Lsi4_outer
.Lsi4_done:
    ret

    .section .note.GNU-stack,"",@progbits