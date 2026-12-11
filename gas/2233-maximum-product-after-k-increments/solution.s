# LeetCode 2233. Maximum Product After K Increments
# int maximumProduct(int *nums, int numsSize, int k)
# 要让乘积最大，每次都应该把当前最小的元素加一。用最小堆模拟 k 次，
# 最后对 1e9+7 取模求积（中间乘法用 64 位）。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

    .text
    .globl  maximumProduct
    .type   maximumProduct, @function
maximumProduct:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    leaq    mpr_heap(%rip), %rbx
    movl    %esi, %r12d             # n
    movl    %edx, %r13d             # k

    xorl    %ecx, %ecx
.Lmp_copy:
    cmpl    %r12d, %ecx
    jge     .Lmp_copied
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lmp_copy

.Lmp_copied:
    # 建小顶堆
    movl    %r12d, %r14d
    shrl    $1, %r14d
    decl    %r14d
.Lmp_build:
    testl   %r14d, %r14d
    js      .Lmp_built
    movq    %rbx, %rdi
    movl    %r14d, %esi
    movl    %r12d, %edx
    call    .Lmin_sift
    decl    %r14d
    jmp     .Lmp_build

.Lmp_built:
.Lmp_inc_loop:
    testl   %r13d, %r13d
    jz      .Lmp_product
    incl    (%rbx)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r12d, %edx
    call    .Lmin_sift
    decl    %r13d
    jmp     .Lmp_inc_loop

.Lmp_product:
    movq    $1, %r14                # 乘积
    xorl    %r15d, %r15d
.Lmp_mul:
    cmpl    %r12d, %r15d
    jge     .Lmp_done
    movslq  (%rbx,%r15,4), %rax
    imulq   %r14, %rax
    movl    $1000000007, %ecx
    xorl    %edx, %edx
    divq    %rcx
    movq    %rdx, %r14
    incl    %r15d
    jmp     .Lmp_mul
.Lmp_done:
    movq    %r14, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maximumProduct, .-maximumProduct

# void min_sift(int *a, int start, int end)：小顶堆下沉，end 开区间
.Lmin_sift:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lmns_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lmns_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lmns_no_right
    movl    (%rdi,%rcx,4), %r10d
    cmpl    %r10d, (%rdi,%r9,4)
    jge     .Lmns_no_right
    movl    %r9d, %ecx
.Lmns_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jle     .Lmns_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lmns_loop
.Lmns_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .bss
    .align  4
mpr_heap:
    .zero   400000

    .section .note.GNU-stack,"",@progbits