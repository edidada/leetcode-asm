# LeetCode 81. Search in Rotated Sorted Array II
# int search2(int *nums, int numsSize, int target)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = n, edx = target
# 二分 + 重复值收缩边界

    .text
    .globl  search2
    .type   search2, @function
search2:
    xorl    %r8d, %r8d              # lo
    movl    %esi, %r9d
    decl    %r9d                    # hi
.Ls2_loop:
    cmpl    %r9d, %r8d
    jg      .Ls2_no
    movl    %r8d, %eax
    addl    %r9d, %eax
    shrl    $1, %eax                # mid
    movl    (%rdi,%rax,4), %ecx
    cmpl    %edx, %ecx
    je      .Ls2_yes
    movl    (%rdi,%r8,4), %r10d
    cmpl    %ecx, %r10d
    je      .Ls2_shrink_lo          # 左端与中点相等，无法判定，收缩
    movl    (%rdi,%r9,4), %r10d
    cmpl    %ecx, %r10d
    je      .Ls2_shrink_hi          # 右端与中点相等
    movl    (%rdi,%r8,4), %r10d
    cmpl    %ecx, %r10d
    jg      .Ls2_right_sorted
    cmpl    %r10d, %edx
    jl      .Ls2_go_right
    cmpl    %ecx, %edx
    jge     .Ls2_go_right
    movl    %eax, %r9d
    decl    %r9d
    jmp     .Ls2_loop
.Ls2_right_sorted:
    cmpl    %ecx, %edx
    jle     .Ls2_go_left
    movl    (%rdi,%r9,4), %r10d
    cmpl    %r10d, %edx
    jg      .Ls2_go_left
.Ls2_go_right:
    movl    %eax, %r8d
    incl    %r8d
    jmp     .Ls2_loop
.Ls2_go_left:
    movl    %eax, %r9d
    decl    %r9d
    jmp     .Ls2_loop
.Ls2_shrink_lo:
    incl    %r8d
    jmp     .Ls2_loop
.Ls2_shrink_hi:
    decl    %r9d
    jmp     .Ls2_loop
.Ls2_yes:
    movl    $1, %eax
    ret
.Ls2_no:
    xorl    %eax, %eax
    ret
    .size   search2, .-search2

    .section .note.GNU-stack,"",@progbits