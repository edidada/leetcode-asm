# LeetCode 3020. Find the Maximum Number of Elements in Subset
# int maximumLength(int *nums, int numsSize)
# 合法子集形如 [x, x^2, x^4, ..., x^4, x^2, x]。
# 对每个不同的 x，沿平方链向上走；链上中间层各需要两个元素，
# 峰值只需要一个元素。x = 1 时答案是不超过出现次数的最大奇数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maximumLength
    .type   maximumLength, @function
maximumLength:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp                # 保持调用前 16 字节对齐

    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # n
    testl   %r13d, %r13d
    jle     .Lml_zero

    movq    %r12, %rdi
    movl    %r13d, %esi
    call    .Lmle_heapsort          # 升序排序，便于统计和二分

    xorl    %r14d, %r14d            # i
    xorl    %r15d, %r15d            # best
.Lml_main:
    cmpl    %r13d, %r14d
    jge     .Lml_finish
    movl    (%r12,%r14,4), %eax
    movl    %eax, %edx
    movq    %r12, %rdi
    movl    %r13d, %esi
    call    .Lmle_count             # 当前不同值的出现次数
    movl    %eax, %r10d
    movl    (%r12,%r14,4), %eax
    cmpl    $1, %eax
    je      .Lml_one

    movl    %eax, %ebx              # cur = x
    xorl    %ebp, %ebp              # 已经成对向上的层数
    movl    %r10d, %r11d            # count(cur)
.Lml_chain:
    cmpl    $2, %r11d
    jb      .Lml_peak
    movl    %ebx, %eax
    imulq   %rax, %rax              # cur * cur
    cmpq    $1000000000, %rax
    ja      .Lml_peak
    movl    %eax, %r11d             # sq
    movl    %r11d, %edx
    movq    %r12, %rdi
    movl    %r13d, %esi
    call    .Lmle_count
    testl   %eax, %eax
    jz      .Lml_peak
    incl    %ebp
    movl    %r11d, %ebx             # cur = sq
    movl    %eax, %r11d             # count(sq)
    jmp     .Lml_chain

.Lml_peak:
    leal    1(%rbp,%rbp), %eax      # 两侧成对 + 中间一个
    cmpl    %r15d, %eax
    jle     .Lml_advance
    movl    %eax, %r15d
.Lml_advance:
    addl    %r10d, %r14d
    jmp     .Lml_main

.Lml_one:
    movl    %r10d, %eax             # 1 的链全是 1，取最大奇数
    testl   $1, %eax
    jnz     .Lml_one_ok
    decl    %eax
.Lml_one_ok:
    cmpl    %r15d, %eax
    jle     .Lml_one_advance
    movl    %eax, %r15d
.Lml_one_advance:
    addl    %r10d, %r14d
    jmp     .Lml_main

.Lml_finish:
    movl    %r15d, %eax
    jmp     .Lml_epilogue
.Lml_zero:
    xorl    %eax, %eax
.Lml_epilogue:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maximumLength, .-maximumLength

# 堆排序：rdi = 数组, esi = 长度
.Lmle_heapsort:
    pushq   %r12
    pushq   %r13
    subq    $8, %rsp
    movl    %esi, %r12d
    movl    %esi, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lmle_build:
    testl   %r13d, %r13d
    js      .Lmle_built
    movl    %r12d, %esi
    movl    %r13d, %edx
    call    .Lmle_sift
    decl    %r13d
    jmp     .Lmle_build
.Lmle_built:
    movl    %r12d, %r13d
    decl    %r13d
.Lmle_extract:
    testl   %r13d, %r13d
    jle     .Lmle_done
    movl    (%rdi), %eax
    movl    (%rdi,%r13,4), %ecx
    movl    %ecx, (%rdi)
    movl    %eax, (%rdi,%r13,4)
    movl    %r13d, %esi
    xorl    %edx, %edx
    call    .Lmle_sift
    decl    %r13d
    jmp     .Lmle_extract
.Lmle_done:
    addq    $8, %rsp
    popq    %r13
    popq    %r12
    ret

# 下沉：rdi = 数组, esi = 堆大小, edx = 根下标
.Lmle_sift:
    movl    %edx, %eax
.Lmle_sift_loop:
    leal    1(%rax,%rax), %ecx      # 左孩子
    cmpl    %esi, %ecx
    jge     .Lmle_sift_done
    movl    %ecx, %r8d
    incl    %r8d                    # 右孩子
    movl    (%rdi,%rcx,4), %r9d
    movl    (%rdi,%rax,4), %r10d
    cmpl    %r10d, %r9d
    jle     .Lmle_right
    movl    %ecx, %r11d
    jmp     .Lmle_check_right
.Lmle_right:
    movl    %eax, %r11d
.Lmle_check_right:
    cmpl    %esi, %r8d
    jge     .Lmle_maybe_swap
    movl    (%rdi,%r8,4), %r9d
    movl    (%rdi,%r11,4), %r10d
    cmpl    %r10d, %r9d
    jle     .Lmle_maybe_swap
    movl    %r8d, %r11d
.Lmle_maybe_swap:
    cmpl    %eax, %r11d
    je      .Lmle_sift_done
    movl    (%rdi,%rax,4), %r9d
    movl    (%rdi,%r11,4), %r10d
    movl    %r10d, (%rdi,%rax,4)
    movl    %r9d, (%rdi,%r11,4)
    movl    %r11d, %eax
    jmp     .Lmle_sift_loop
.Lmle_sift_done:
    ret

# 统计：rdi = 有序数组, esi = 长度, edx = 值 -> eax = 出现次数
.Lmle_count:
    xorl    %eax, %eax
    movl    %esi, %ecx
.Lmle_lb:
    cmpl    %ecx, %eax
    jge     .Lmle_lb_done
    leal    (%rax,%rcx), %r9d
    shrl    $1, %r9d
    cmpl    %edx, (%rdi,%r9,4)
    jl      .Lmle_lb_right
    movl    %r9d, %ecx
    jmp     .Lmle_lb
.Lmle_lb_right:
    leal    1(%r9), %eax
    jmp     .Lmle_lb
.Lmle_lb_done:
    movl    %eax, %r8d
    xorl    %eax, %eax
    movl    %esi, %ecx
.Lmle_ub:
    cmpl    %ecx, %eax
    jge     .Lmle_ub_done
    leal    (%rax,%rcx), %r9d
    shrl    $1, %r9d
    cmpl    %edx, (%rdi,%r9,4)
    jle     .Lmle_ub_right
    movl    %r9d, %ecx
    jmp     .Lmle_ub
.Lmle_ub_right:
    leal    1(%r9), %eax
    jmp     .Lmle_ub
.Lmle_ub_done:
    subl    %r8d, %eax
    ret

    .section .note.GNU-stack,"",@progbits