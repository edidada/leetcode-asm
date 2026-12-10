# LeetCode 560. Subarray Sum Equals K
# int subarraySum(int *nums, int n, int k)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = n, edx = k
# 前缀和 + 哈希计数：统计出现过 prefix - k 的次数

    .text
    .globl  subarraySum
    .type   subarraySum, @function
subarraySum:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp
    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # n
    movl    %edx, %r14d             # k
    leaq    ss_used(%rip), %r15
    leaq    ss_keys(%rip), %rbp
    leaq    ss_cnt(%rip), %rbx
    movq    %r15, %rdi
    xorl    %eax, %eax
    movl    $524288, %ecx
    rep stosb                       # 清空占用位图
    movl    $524287, %r9d           # 掩码
    xorl    %r10d, %r10d
    xorl    %r11d, %r11d
    xorq    %rdi, %rdi              # 答案
.Lss_insert_zero:
    xorl    %eax, %eax
    movl    %eax, %r10d
.Lss_probe0:
    cmpb    $0, (%r15,%r10)
    je      .Lss_ins0
    incl    %r10d
    andl    %r9d, %r10d
    jmp     .Lss_probe0
.Lss_ins0:
    movb    $1, (%r15,%r10)
    movl    $0, (%rbp,%r10,4)       # 前缀和 0 出现一次
    movl    $1, (%rbx,%r10,4)
    xorl    %ecx, %ecx
    xorl    %edx, %edx              # 当前前缀和
.Lss_loop:
    cmpl    %r13d, %ecx
    jge     .Lss_done
    movl    (%r12,%rcx,4), %eax
    addl    %eax, %edx
    movl    %edx, %eax
    subl    %r14d, %eax
    movl    %eax, %r8d              # 需要查找的 prefix - k
    movl    $2654435761, %r11d
    imull   %r11d, %eax
    shrl    $13, %eax
    movl    %eax, %r10d
.Lss_lookup:
    cmpb    $0, (%r15,%r10)
    je      .Lss_missing
    cmpl    %r8d, (%rbp,%r10,4)
    je      .Lss_hit
    incl    %r10d
    andl    %r9d, %r10d
    jmp     .Lss_lookup
.Lss_hit:
    movl    (%rbx,%r10,4), %eax
    addq    %rax, %rdi              # 答案累加
.Lss_missing:
    movl    %edx, %eax
    movl    $2654435761, %r11d
    imull   %r11d, %eax
    shrl    $13, %eax
    movl    %eax, %r10d
.Lss_probe_ins:
    cmpb    $0, (%r15,%r10)
    je      .Lss_ins
    cmpl    %edx, (%rbp,%r10,4)
    je      .Lss_inc
    incl    %r10d
    andl    %r9d, %r10d
    jmp     .Lss_probe_ins
.Lss_inc:
    incl    (%rbx,%r10,4)
    jmp     .Lss_next
.Lss_ins:
    movb    $1, (%r15,%r10)
    movl    %edx, (%rbp,%r10,4)
    movl    $1, (%rbx,%r10,4)
.Lss_next:
    incl    %ecx
    jmp     .Lss_loop
.Lss_done:
    movq    %rdi, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   subarraySum, .-subarraySum

    .bss
    .align  16
ss_keys:
    .zero   2097152
ss_cnt:
    .zero   2097152
ss_used:
    .zero   524288

    .section .note.GNU-stack,"",@progbits