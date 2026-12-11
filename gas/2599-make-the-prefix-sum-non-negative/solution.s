# LeetCode 2599. Make the Prefix Sum Non-negative
# int makePrefSumNonNegative(int *nums, int numsSize)
# 从左到右累加前缀和，同时把负数放入最小堆；
# 前缀和为负时，把最小的负数移到末尾。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  makePrefSumNonNegative
    .type   makePrefSumNonNegative, @function
makePrefSumNonNegative:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12
    movl    %esi, %r13d
    leaq    ps_heap(%rip), %r14
    xorl    %r8d, %r8d              # prefix sum (64-bit)
    xorl    %r9d, %r9d              # heap size
    xorl    %r10d, %r10d            # operations
    xorl    %r11d, %r11d            # index

.Lps_loop:
    cmpl    %r13d, %r11d
    jge     .Lps_done
    movslq  (%r12,%r11,4), %rax
    addq    %rax, %r8
    testq   %rax, %rax
    jns     .Lps_after_push

    # 把负数压入最小堆
    movl    %r9d, %ecx
    movq    %rax, (%r14,%rcx,8)
    incl    %r9d
.Lps_sift_up:
    testl   %ecx, %ecx
    jz      .Lps_up_done
    movl    %ecx, %edx
    decl    %edx
    shrl    $1, %edx
    movq    (%r14,%rdx,8), %rbx
    cmpq    %rax, %rbx
    jle     .Lps_up_done
    movq    %rbx, (%r14,%rcx,8)
    movl    %edx, %ecx
    jmp     .Lps_sift_up
.Lps_up_done:
    movq    %rax, (%r14,%rcx,8)

.Lps_after_push:
    testq   %r8, %r8
    jns     .Lps_next
    cmpl    $0, %r9d
    je      .Lps_next

    # 弹出堆顶（最小的负数）
    movq    (%r14), %rax
    movl    %r9d, %edx
    decl    %edx
    movq    (%r14,%rdx,8), %rcx
    decl    %r9d
    testl   %r9d, %r9d
    jz      .Lps_popped

    xorl    %ebx, %ebx              # pos = 0
.Lps_sift_down:
    leal    1(%rbx,%rbx), %edx      # left child
    cmpl    %r9d, %edx
    jge     .Lps_place_last
    movq    (%r14,%rdx,8), %rsi
    leal    1(%rdx), %ebp           # right child index
    cmpl    %r9d, %ebp
    jge     .Lps_child_ready
    movq    (%r14,%rbp,8), %rdi
    cmpq    %rsi, %rdi
    jge     .Lps_child_ready
    movq    %rdi, %rsi
    movl    %ebp, %edx
.Lps_child_ready:
    cmpq    %rcx, %rsi
    jge     .Lps_place_last
    movq    %rsi, (%r14,%rbx,8)
    movl    %edx, %ebx
    jmp     .Lps_sift_down
.Lps_place_last:
    movq    %rcx, (%r14,%rbx,8)
.Lps_popped:
    subq    %rax, %r8
    incl    %r10d
    jmp     .Lps_after_push

.Lps_next:
    incl    %r11d
    jmp     .Lps_loop

.Lps_done:
    movl    %r10d, %eax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   makePrefSumNonNegative, .-makePrefSumNonNegative

    .bss
    .align  8
ps_heap:
    .zero   800040

    .section .note.GNU-stack,"",@progbits