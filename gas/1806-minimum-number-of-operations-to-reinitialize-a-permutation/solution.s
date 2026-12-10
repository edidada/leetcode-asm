# LeetCode 1806. Minimum Number of Operations to Reinitialize a Permutation
# int reinitializePermutation(int n)
# 从恒等排列开始，反复应用题目定义的置换，直到再次得到恒等排列。
#
# 置换规则: x 为偶数 -> x/2；x 为奇数 -> n/2 + (x-1)/2
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  reinitializePermutation
    .type   reinitializePermutation, @function
reinitializePermutation:
    cmpl    $1, %edi
    jle     .Lrp_zero

    movl    %edi, %r8d              # n
    leaq    reinitialize_cur(%rip), %r9
    leaq    reinitialize_next(%rip), %r10

    xorl    %ecx, %ecx
.Lrp_init:
    cmpl    %r8d, %ecx
    jge     .Lrp_start
    movl    %ecx, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lrp_init

.Lrp_start:
    xorl    %r11d, %r11d            # operations = 0

.Lrp_step:
    xorl    %ecx, %ecx              # i = 0
.Lrp_transform:
    cmpl    %r8d, %ecx
    jge     .Lrp_check
    movl    (%r9,%rcx,4), %eax
    testl   $1, %eax
    jnz     .Lrp_odd
    shrl    $1, %eax
    jmp     .Lrp_store

.Lrp_odd:
    movl    %r8d, %edx
    shrl    $1, %edx
    decl    %eax
    shrl    $1, %eax
    addl    %edx, %eax

.Lrp_store:
    movl    %eax, (%r10,%rcx,4)
    incl    %ecx
    jmp     .Lrp_transform

.Lrp_check:
    incl    %r11d
    xorl    %ecx, %ecx
.Lrp_check_loop:
    cmpl    %r8d, %ecx
    jge     .Lrp_done
    movl    (%r10,%rcx,4), %eax
    cmpl    %ecx, %eax
    jne     .Lrp_copy_back
    incl    %ecx
    jmp     .Lrp_check_loop

.Lrp_copy_back:
    xorl    %ecx, %ecx
.Lrp_copy_loop:
    cmpl    %r8d, %ecx
    jge     .Lrp_step
    movl    (%r10,%rcx,4), %eax
    movl    %eax, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lrp_copy_loop

.Lrp_done:
    movl    %r11d, %eax
    ret

.Lrp_zero:
    xorl    %eax, %eax
    ret
    .size   reinitializePermutation, .-reinitializePermutation

    .bss
    .align  4
reinitialize_cur:
    .zero   4004
reinitialize_next:
    .zero   4004

    .section .note.GNU-stack,"",@progbits