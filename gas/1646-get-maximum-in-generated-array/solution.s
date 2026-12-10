# LeetCode 1646. Get Maximum in Generated Array
# int getMaximumGenerated(int n)
# 按规则生成 nums[0..n]：偶数下标取 nums[i/2]，奇数下标取
# nums[i/2] + nums[i/2+1]，同时维护最大值。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  getMaximumGenerated
    .type   getMaximumGenerated, @function
getMaximumGenerated:
    leaq    gen_nums(%rip), %r8
    movl    $0, (%r8)
    testl   %edi, %edi
    jz      .Lgg_zero
    movl    $1, 4(%r8)
    movl    $1, %eax                # max
    movl    $2, %ecx                # i
.Lgg_loop:
    cmpl    %edi, %ecx
    jg      .Lgg_done
    movl    %ecx, %edx
    shrl    $1, %edx
    testl   $1, %ecx
    jnz     .Lgg_odd
    movl    (%r8,%rdx,4), %r9d
    movl    %r9d, (%r8,%rcx,4)
    jmp     .Lgg_update
.Lgg_odd:
    movl    (%r8,%rdx,4), %r9d
    addl    4(%r8,%rdx,4), %r9d
    movl    %r9d, (%r8,%rcx,4)
.Lgg_update:
    cmpl    %eax, %r9d
    jle     .Lgg_next
    movl    %r9d, %eax
.Lgg_next:
    incl    %ecx
    jmp     .Lgg_loop
.Lgg_done:
    ret
.Lgg_zero:
    xorl    %eax, %eax
    ret
    .size   getMaximumGenerated, .-getMaximumGenerated

    .bss
    .align  4
gen_nums:
    .zero   512

    .section .note.GNU-stack,"",@progbits