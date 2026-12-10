# LeetCode 215. Kth Largest Element in an Array
# int findKthLargest(int *nums, int numsSize, int k)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = n, edx = k
# 复制到静态缓冲区后堆排序，取第 n-k 个（升序）

    .text
    .globl  findKthLargest
    .type   findKthLargest, @function
findKthLargest:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    movq    %rdi, %rbx
    movl    %edx, %r12d             # k
    movl    %esi, %ebp              # n
    leaq    kl_arr(%rip), %rdi
    xorl    %ecx, %ecx
.Lkl_copy:
    cmpl    %esi, %ecx
    jge     .Lkl_sorted
    movl    (%rbx,%rcx,4), %eax
    movl    %eax, (%rdi,%rcx,4)
    incl    %ecx
    jmp     .Lkl_copy
.Lkl_sorted:
    movl    %ebp, %esi
    call    .Lheap_sort
    movl    %ebp, %eax
    subl    %r12d, %eax
    leaq    kl_arr(%rip), %rdx
    movl    (%rdx,%rax,4), %eax
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   findKthLargest, .-findKthLargest

# 原地升序堆排序：%rdi = 数组，%esi = 长度
.Lheap_sort:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    subq    $8, %rsp
    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    %r12d, %ecx
    shrl    $1, %ecx
    decl    %ecx                    # 最后一个非叶结点
.Lhs_build:
    cmpl    $0, %ecx
    jl      .Lhs_build_done
    movl    %ecx, %r14d
    movq    %rbx, %rdi
    movl    %ecx, %esi
    movl    %r12d, %edx
    call    .Lsift_down
    movl    %r14d, %ecx
    decl    %ecx
    jmp     .Lhs_build
.Lhs_build_done:
    movl    %r12d, %r13d
    decl    %r13d
.Lhs_extract:
    cmpl    $0, %r13d
    jle     .Lhs_done
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)            # 堆顶换成末尾元素
    movl    %eax, (%rbx,%r13,4)     # 最大值放到末尾
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lsift_down
    decl    %r13d
    jmp     .Lhs_extract
.Lhs_done:
    addq    $8, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

# 下沉：%rdi = 数组，%esi = 起点，%edx = 长度（大顶堆）
.Lsift_down:
    movl    %esi, %eax              # 当前下标
.Lsd_loop:
    movl    %eax, %ecx
    shll    $1, %ecx
    incl    %ecx                    # 左孩子
    cmpl    %edx, %ecx
    jge     .Lsd_done
    movl    %ecx, %r8d
    incl    %r8d                    # 右孩子
    cmpl    %edx, %r8d
    jge     .Lsd_have
    movl    (%rdi,%rcx,4), %r9d
    movl    (%rdi,%r8,4), %r10d
    cmpl    %r9d, %r10d
    jle     .Lsd_have
    movl    %r8d, %ecx              # 取较大的孩子
.Lsd_have:
    movl    (%rdi,%rcx,4), %r9d
    movl    (%rdi,%rax,4), %r10d
    cmpl    %r9d, %r10d
    jge     .Lsd_done               # 已满足大顶堆
    movl    %r9d, (%rdi,%rax,4)
    movl    %r10d, (%rdi,%rcx,4)
    movl    %ecx, %eax
    jmp     .Lsd_loop
.Lsd_done:
    ret

    .bss
    .align  16
kl_arr:
    .zero   400004

    .section .note.GNU-stack,"",@progbits