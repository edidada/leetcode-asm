# LeetCode 1968. Array With Elements Not Equal to Average of Neighbors
# int *rearrangeArray(int *nums, int numsSize, int *returnSize)
# 先升序排序，再把排序结果交错排列：偶数下标放较小的一半，奇数下标放
# 较大的一半，这样任意相邻三个元素都不会构成等差关系。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  rearrangeArray
    .type   rearrangeArray, @function
rearrangeArray:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movl    %esi, (%rdx)            # *returnSize = n
    movl    %esi, %r12d             # n
    leaq    sorted_buf(%rip), %rbx
    leaq    rearr_res(%rip), %r13

    # 复制到静态缓冲区
    xorl    %ecx, %ecx
.Lra_copy:
    cmpl    %r12d, %ecx
    jge     .Lra_sort
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lra_copy

.Lra_sort:
    cmpl    $2, %r12d
    jl      .Lra_fill
    movl    %r12d, %r14d
    shrl    $1, %r14d
    decl    %r14d
.Lra_build:
    cmpl    $0, %r14d
    jl      .Lra_extract_setup
    movq    %rbx, %rdi
    movl    %r14d, %esi
    movl    %r12d, %edx
    call    .Lsift_down
    decl    %r14d
    jmp     .Lra_build
.Lra_extract_setup:
    movl    %r12d, %r14d
    decl    %r14d
.Lra_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r14,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r14,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r14d, %edx
    call    .Lsift_down
    decl    %r14d
    jnz     .Lra_extract

.Lra_fill:
    movl    %r12d, %eax
    incl    %eax
    shrl    $1, %eax                # mid = (n + 1) / 2
    xorl    %ecx, %ecx
.Lra_fill_loop:
    cmpl    %r12d, %ecx
    jge     .Lra_done
    movl    %ecx, %edx
    shrl    $1, %edx                # k = i / 2
    testl   $1, %ecx
    jnz     .Lra_odd
    movl    (%rbx,%rdx,4), %r8d
    jmp     .Lra_store
.Lra_odd:
    addl    %eax, %edx
    movl    (%rbx,%rdx,4), %r8d
.Lra_store:
    movl    %r8d, (%r13,%rcx,4)
    incl    %ecx
    jmp     .Lra_fill_loop

.Lra_done:
    movq    %r13, %rax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   rearrangeArray, .-rearrangeArray

# void sift_down(int *a, int start, int end)
# 升序堆排序使用的大顶堆，end 为开区间
.Lsift_down:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lsd_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lsd_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lsd_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lsd_no_right
    movl    %r9d, %ecx
.Lsd_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Lsd_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lsd_loop
.Lsd_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .bss
    .align  4
sorted_buf:
    .zero   400000
rearr_res:
    .zero   400000

    .section .note.GNU-stack,"",@progbits