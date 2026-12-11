# LeetCode 2521. Distinct Prime Factors of Product of Array
# int distinctPrimeFactors(int *nums, int numsSize)
# 乘积的不同质因数就是所有 nums[i] 的质因数的并集。
# 对每个数试除分解，把质因数标记到布尔数组中，最后统计标记个数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  distinctPrimeFactors
    .type   distinctPrimeFactors, @function
distinctPrimeFactors:
    pushq   %rbx
    leaq    dpf_seen(%rip), %r8
    movq    %rdi, %r9               # nums
    movq    %r8, %rdi
    movl    $1002, %ecx
    xorl    %eax, %eax
    cld
    rep stosb

    xorl    %ecx, %ecx
.Ldpf_num:
    cmpl    %esi, %ecx
    jge     .Ldpf_count
    movl    (%r9,%rcx,4), %ebx      # x
    movl    $2, %r10d
.Ldpf_factor:
    movl    %r10d, %edx
    imull   %r10d, %edx
    cmpl    %ebx, %edx
    jg      .Ldpf_remainder
    movl    %ebx, %eax
    xorl    %edx, %edx
    divl    %r10d
    testl   %edx, %edx
    jnz     .Ldpf_next_divisor
    movl    %eax, %ebx
    movb    $1, (%r8,%r10)
    jmp     .Ldpf_factor
.Ldpf_next_divisor:
    incl    %r10d
    jmp     .Ldpf_factor
.Ldpf_remainder:
    cmpl    $1, %ebx
    jle     .Ldpf_next_num
    movb    $1, (%r8,%rbx)
.Ldpf_next_num:
    incl    %ecx
    jmp     .Ldpf_num

.Ldpf_count:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Ldpf_cnt:
    cmpl    $1001, %ecx
    jge     .Ldpf_done
    movzbl  (%r8,%rcx), %edx
    addl    %edx, %eax
    incl    %ecx
    jmp     .Ldpf_cnt
.Ldpf_done:
    popq    %rbx
    ret
    .size   distinctPrimeFactors, .-distinctPrimeFactors

    .bss
    .align  1
dpf_seen:
    .zero   1002

    .section .note.GNU-stack,"",@progbits