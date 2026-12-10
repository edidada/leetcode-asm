# LeetCode 1726. Tuple with Same Product
# int tupleSameProduct(int *nums, int numsSize)
# 枚举所有下标对并记录乘积，排序后统计相同乘积出现的次数 k，
# 每组贡献 8 * C(k, 2) = 4 * k * (k - 1)。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  tupleSameProduct
    .type   tupleSameProduct, @function
tupleSameProduct:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # n
    leaq    tp_prod(%rip), %rdi
    xorl    %r14d, %r14d            # 下标对数量

    xorl    %ecx, %ecx
.Ltp_outer:
    movl    %r13d, %eax
    decl    %eax
    cmpl    %eax, %ecx
    jge     .Ltp_heapify
    leal    1(%rcx), %edx
.Ltp_inner:
    cmpl    %r13d, %edx
    jge     .Ltp_next_i
    movslq  (%r12,%rcx,4), %rax
    movslq  (%r12,%rdx,4), %r8
    imulq   %r8, %rax
    movq    %rax, (%rdi,%r14,8)
    incl    %r14d
    incl    %edx
    jmp     .Ltp_inner
.Ltp_next_i:
    incl    %ecx
    jmp     .Ltp_outer

.Ltp_heapify:
    movl    %r14d, %edx
    movl    %edx, %r15d
    sarl    $1, %r15d
    decl    %r15d
.Ltp_heap_loop:
    testl   %r15d, %r15d
    js      .Ltp_sort_start
    movl    %r15d, %esi
    call    .Ltp_sift
    decl    %r15d
    jmp     .Ltp_heap_loop

.Ltp_sort_start:
    movl    %r14d, %r15d
    decl    %r15d
.Ltp_sort_loop:
    testl   %r15d, %r15d
    jle     .Ltp_count
    movq    (%rdi), %rax
    movq    (%rdi,%r15,8), %rcx
    movq    %rcx, (%rdi)
    movq    %rax, (%rdi,%r15,8)
    xorl    %esi, %esi
    movl    %r15d, %edx
    call    .Ltp_sift
    decl    %r15d
    jmp     .Ltp_sort_loop

.Ltp_count:
    xorl    %r8d, %r8d              # 下标
    xorl    %r9d, %r9d              # 答案
.Ltp_run_outer:
    cmpl    %r14d, %r8d
    jge     .Ltp_done
    movq    (%rdi,%r8,8), %rax      # 当前乘积
    xorl    %ecx, %ecx              # 相同乘积个数
.Ltp_run_inner:
    cmpl    %r14d, %r8d
    jge     .Ltp_run_end
    cmpq    %rax, (%rdi,%r8,8)
    jne     .Ltp_run_end
    incl    %ecx
    incl    %r8d
    jmp     .Ltp_run_inner
.Ltp_run_end:
    movl    %ecx, %edx
    decl    %edx
    movslq  %ecx, %rax
    movslq  %edx, %rdx
    imulq   %rdx, %rax
    shlq    $2, %rax                # 4 * k * (k-1)
    addq    %rax, %r9
    jmp     .Ltp_run_outer

.Ltp_done:
    movl    %r9d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   tupleSameProduct, .-tupleSameProduct

# rdi = 数组基址, esi = 起始下标, edx = 堆大小
.Ltp_sift:
.Ltp_loop:
    leal    1(%rsi,%rsi), %eax
    cmpl    %edx, %eax
    jge     .Ltp_done_sift
    leal    1(%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Ltp_compare
    movq    (%rdi,%rax,8), %r8
    movq    (%rdi,%rcx,8), %r9
    cmpq    %r8, %r9
    jle     .Ltp_compare
    movl    %ecx, %eax
.Ltp_compare:
    movq    (%rdi,%rsi,8), %r8
    movq    (%rdi,%rax,8), %r9
    cmpq    %r9, %r8
    jge     .Ltp_done_sift
    movq    %r9, (%rdi,%rsi,8)
    movq    %r8, (%rdi,%rax,8)
    movl    %eax, %esi
    jmp     .Ltp_loop
.Ltp_done_sift:
    ret

    .bss
    .align  8
tp_prod:
    .zero   4000040

    .section .note.GNU-stack,"",@progbits