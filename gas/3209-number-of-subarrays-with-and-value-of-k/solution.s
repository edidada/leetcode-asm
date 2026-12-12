# LeetCode 3209. Number of Subarrays With AND Value of K
# long long countSubarrays(int *nums, int numsSize, int k)
# 对每个右端点，维护以它为结尾的所有子数组的不同 AND 值及出现次数。
# 不同 AND 值最多约 30 个，逐元素与 x 做 AND 后合并相邻相同值即可。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 rax

    .text
    .globl  countSubarrays
    .type   countSubarrays, @function
countSubarrays:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx
    movl    %esi, %ebp              # n
    movl    %edx, %r12d             # k
    testl   %ebp, %ebp
    jle     .Lsa_zero

    leaq    sa_val(%rip), %rdi
    movl    $64, %ecx
    xorl    %eax, %eax
    cld
    rep stosl
    leaq    sa_cnt(%rip), %rdi
    movl    $64, %ecx
    xorl    %eax, %eax
    rep stosl
    leaq    sb_val(%rip), %rdi
    movl    $64, %ecx
    xorl    %eax, %eax
    rep stosl
    leaq    sb_cnt(%rip), %rdi
    movl    $64, %ecx
    xorl    %eax, %eax
    rep stosl

    leaq    sa_val(%rip), %r13
    leaq    sa_cnt(%rip), %r14
    leaq    sb_val(%rip), %r8
    leaq    sb_cnt(%rip), %r9
    xorq    %rsi, %rsi              # 答案
    xorl    %r10d, %r10d            # 前一个列表长度
    xorl    %r11d, %r11d            # i
.Lsa_outer:
    cmpl    %ebp, %r11d
    jge     .Lsa_done
    movl    (%rbx,%r11,4), %edx     # x
    xorl    %r15d, %r15d            # 当前列表长度 q
    movl    %edx, (%r8)
    movl    $1, (%r9)
    incl    %r15d
    xorl    %ecx, %ecx              # j
.Lsa_inner:
    cmpl    %r10d, %ecx
    jge     .Lsa_after_build
    movl    (%r13,%rcx,4), %eax
    andl    %edx, %eax
    movl    %r15d, %edi
    decl    %edi
    cmpl    (%r8,%rdi,4), %eax
    jne     .Lsa_new_value
    movl    (%r14,%rcx,4), %edi
    addl    %edi, -4(%r9,%r15,4)
    jmp     .Lsa_next_j
.Lsa_new_value:
    movl    %eax, (%r8,%r15,4)
    movl    (%r14,%rcx,4), %edi
    movl    %edi, (%r9,%r15,4)
    incl    %r15d
.Lsa_next_j:
    incl    %ecx
    jmp     .Lsa_inner
.Lsa_after_build:
    xorl    %ecx, %ecx
.Lsa_scan:
    cmpl    %r15d, %ecx
    jge     .Lsa_copy_back
    cmpl    %r12d, (%r8,%rcx,4)
    jne     .Lsa_scan_next
    movl    (%r9,%rcx,4), %eax
    addq    %rax, %rsi
.Lsa_scan_next:
    incl    %ecx
    jmp     .Lsa_scan
.Lsa_copy_back:
    xorl    %ecx, %ecx
.Lsa_cp:
    cmpl    %r15d, %ecx
    jge     .Lsa_next_i
    movl    (%r8,%rcx,4), %eax
    movl    %eax, (%r13,%rcx,4)
    movl    (%r9,%rcx,4), %eax
    movl    %eax, (%r14,%rcx,4)
    incl    %ecx
    jmp     .Lsa_cp
.Lsa_next_i:
    movl    %r15d, %r10d
    incl    %r11d
    jmp     .Lsa_outer
.Lsa_done:
    movq    %rsi, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
.Lsa_zero:
    xorl    %eax, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   countSubarrays, .-countSubarrays

    .bss
    .align  8
sa_val:
    .zero   256
sa_cnt:
    .zero   256
sb_val:
    .zero   256
sb_cnt:
    .zero   256

    .section .note.GNU-stack,"",@progbits