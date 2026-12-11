# LeetCode 2470. Number of Subarrays With LCM Equal to K
# int subarrayLCM(int *nums, int numsSize, int k)
# 枚举左端点并向右扩展，维护当前子数组的 LCM。LCM 单调不减，
# 一旦超过 k 就可以停止扩展；等于 k 时计数加一。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

    .text
    .globl  subarrayLCM
    .type   subarrayLCM, @function
subarrayLCM:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12

    movl    %edx, %r12d             # k
    xorl    %r8d, %r8d              # answer
    xorl    %ecx, %ecx              # i

.Lsl_outer:
    cmpl    %esi, %ecx
    jge     .Lsl_done
    movq    $1, %r9                 # current lcm
    movl    %ecx, %ebp              # j

.Lsl_inner:
    cmpl    %esi, %ebp
    jge     .Lsl_next_outer
    movl    (%rdi,%rbp,4), %r10d    # x

    # gcd(lcm, x)
    movq    %r9, %rbx
    movq    %r10, %r11
.Lsl_gcd:
    testq   %r11, %r11
    jz      .Lsl_gcd_done
    movq    %rbx, %rax
    xorl    %edx, %edx
    divq    %r11
    movq    %r11, %rbx
    movq    %rdx, %r11
    jmp     .Lsl_gcd
.Lsl_gcd_done:
    movq    %r9, %rax
    xorl    %edx, %edx
    divq    %rbx                    # lcm / gcd
    imulq   %r10, %rax              # * x
    movq    %rax, %r9
    cmpq    %r12, %r9
    jg      .Lsl_next_outer         # LCM 已超过 k，后续只会更大
    jne     .Lsl_cont
    incl    %r8d
.Lsl_cont:
    incl    %ebp
    jmp     .Lsl_inner

.Lsl_next_outer:
    incl    %ecx
    jmp     .Lsl_outer

.Lsl_done:
    movl    %r8d, %eax
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   subarrayLCM, .-subarrayLCM

    .section .note.GNU-stack,"",@progbits