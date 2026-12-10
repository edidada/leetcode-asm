# LeetCode 219. Contains Duplicate II
# bool containsNearbyDuplicate(int *nums, int numsSize, int k)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, edx = k
# 哈希表记录每个值最近出现的下标，命中时判断下标差

    .text
    .globl  containsNearbyDuplicate
    .type   containsNearbyDuplicate, @function
containsNearbyDuplicate:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %edx, %ebp              # k
    leaq    cn_used(%rip), %r14
    movq    %r14, %rdi
    movl    $1048576, %ecx
    xorl    %eax, %eax
    rep stosb
    leaq    cn_keys(%rip), %r15
    leaq    cn_last(%rip), %r10
    xorl    %ebx, %ebx
.Lcn_loop:
    cmpl    %r13d, %ebx
    jge     .Lcn_unique
    movslq  (%r12,%rbx,4), %rax
    movq    %rax, %r8
    movabsq $0x9E3779B97F4A7C15, %r9
    imulq   %r9, %r8
    shrq    $44, %r8
.Lcn_probe:
    cmpb    $0, (%r14,%r8)
    jne     .Lcn_occupied
    movb    $1, (%r14,%r8)
    movq    %rax, (%r15,%r8,8)
    movl    %ebx, (%r10,%r8,4)
    jmp     .Lcn_next
.Lcn_occupied:
    cmpq    %rax, (%r15,%r8,8)
    je      .Lcn_hit
    incq    %r8
    andq    $1048575, %r8
    jmp     .Lcn_probe
.Lcn_hit:
    movl    %ebx, %ecx
    subl    (%r10,%r8,4), %ecx      # 与上次出现的距离
    cmpl    %ebp, %ecx
    jle     .Lcn_dup
    movl    %ebx, (%r10,%r8,4)      # 更新最近下标
    jmp     .Lcn_next
.Lcn_next:
    incl    %ebx
    jmp     .Lcn_loop
.Lcn_dup:
    movl    $1, %eax
    jmp     .Lcn_out
.Lcn_unique:
    xorl    %eax, %eax
.Lcn_out:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   containsNearbyDuplicate, .-containsNearbyDuplicate

    .bss
    .align  8
cn_used:
    .zero   1048576
cn_keys:
    .zero   8388608
cn_last:
    .zero   4194304

    .section .note.GNU-stack,"",@progbits