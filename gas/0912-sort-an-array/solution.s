# LeetCode 912. Sort an Array
# int *sortArray(int *nums, int numsSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, rdx = returnSize
# 原地堆排序（升序），O(n log n) 时间、O(1) 额外空间

    .text
    .globl  sortArray
    .type   sortArray, @function
sortArray:
    movl    %esi, (%rdx)
    movq    %rdi, %rax
    cmpl    $2, %esi
    jl      .Lsa_done
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx              # nums
    movl    %esi, %r12d             # n
    movl    %esi, %r13d
    shrl    $1, %r13d
    decl    %r13d                   # 最后一个非叶结点
.Lsa_build_heap:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lsift_down
    decl    %r13d
    jns     .Lsa_build_heap
    movl    %r12d, %r13d
    decl    %r13d                   # end = n - 1
.Lsa_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)            # 堆顶换成末尾元素
    movl    %eax, (%rbx,%r13,4)     # 最大值就位
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lsift_down
    decl    %r13d
    jnz     .Lsa_extract
    movq    %rbx, %rax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
.Lsa_done:
    ret
    .size   sortArray, .-sortArray

# 下沉：%rdi = 数组，%esi = 起点，%edx = 结束（开区间）
.Lsift_down:
    movl    %esi, %eax              # root
    movl    (%rdi,%rax,4), %r8d     # root 值
.Lsd2_loop:
    leal    1(%rax,%rax), %ecx      # 左孩子
    cmpl    %edx, %ecx
    jge     .Lsd2_place
    leal    1(%rcx), %r9d           # 右孩子
    cmpl    %edx, %r9d
    jge     .Lsd2_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lsd2_no_right
    movl    %r9d, %ecx              # 取较大的孩子
.Lsd2_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Lsd2_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lsd2_loop
.Lsd2_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .section .note.GNU-stack,"",@progbits