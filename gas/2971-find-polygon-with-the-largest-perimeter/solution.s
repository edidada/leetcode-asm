# LeetCode 2971. Find Polygon With the Largest Perimeter
# long long largestPerimeter(int *nums, int numsSize)
# 升序排序并求总和，从最大边开始向前考虑：若剩余边之和大于当前边，
# 就得到最大周长；否则去掉当前边继续。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

    .text
    .globl  largestPerimeter
    .type   largestPerimeter, @function
largestPerimeter:
    subq    $8, %rsp
    call    .Lsort_i32
    addq    $8, %rsp

    xorl    %r8d, %r8d              # sum = 0
    xorl    %ecx, %ecx
.Llp_sum:
    cmpl    %esi, %ecx
    jge     .Llp_check
    movslq  (%rdi,%rcx,4), %r9
    addq    %r9, %r8
    incl    %ecx
    jmp     .Llp_sum

.Llp_check:
    movl    %esi, %ecx
    decl    %ecx
.Llp_loop:
    cmpl    $2, %ecx
    jl      .Llp_none
    movslq  (%rdi,%rcx,4), %r9
    subq    %r9, %r8                # 前 i 条边之和
    cmpq    %r9, %r8
    jg      .Llp_found
    decl    %ecx
    jmp     .Llp_loop

.Llp_found:
    leaq    (%r8,%r9), %rax
    ret

.Llp_none:
    movq    $-1, %rax
    ret
    .size   largestPerimeter, .-largestPerimeter

# 插入排序：rdi = 数组, esi = 长度，按升序原地排序
.Lsort_i32:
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
    movl    (%rdi,%rdx,4), %r8d
    cmpl    %eax, %r8d
    jle     .Lsi_place
    movl    %r8d, 4(%rdi,%rdx,4)
    decl    %edx
    jmp     .Lsi_inner
.Lsi_place:
    leal    1(%rdx), %r9d
    movl    %eax, (%rdi,%r9,4)
    incl    %ecx
    jmp     .Lsi_outer
.Lsi_done:
    ret

    .section .note.GNU-stack,"",@progbits