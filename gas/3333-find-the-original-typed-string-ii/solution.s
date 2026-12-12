# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3333. Find the Original Typed String II
    # int possibleStringCount(char *word, int k)
    # 把 word 分成若干连续相同字符段，设第 i 段长度为 L_i。
    # 原始字符串每段至少保留 1 个字符，方案总数为 prod(L_i)。
    # 再减去所有长度 < k 的方案数（DP + 前缀和）。
    #
    # System V AMD64 ABI: rdi = word, esi = k, 返回值 eax
    .bss
    .balign 4
t3333_runs:
    .zero 500005 * 4
t3333_dp:
    .zero 500005 * 4
t3333_ndp:
    .zero 500005 * 4
t3333_pref:
    .zero 500005 * 4
    .text
    .globl possibleStringCount
possibleStringCount:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # word
    movl %esi, %r13d  # k
    xorl %r14d, %r14d
.LpossibleStringCountslen:
    cmpb $0, (%r12,%r14,1)
    je .LpossibleStringCountruns
    incl %r14d
    jmp .LpossibleStringCountslen
.LpossibleStringCountruns:
    leaq t3333_runs(%rip), %r8
    xorl %r9d, %r9d  # 段数
    xorl %ecx, %ecx
    movq $1, %r15  # 总方案数
    movq $1000000007, %r11
.LpossibleStringCountrunloop:
    cmpl %r14d, %ecx
    jge .LpossibleStringCountruns_done
    movzbl (%r12,%rcx,1), %eax
    movl $1, %edx
.LpossibleStringCountrlen:
    leal 1(%rcx), %esi
    cmpl %r14d, %esi
    jge .LpossibleStringCountrend
    cmpb %al, (%r12,%rsi,1)
    jne .LpossibleStringCountrend
    incl %edx
    incl %ecx
    jmp .LpossibleStringCountrlen
.LpossibleStringCountrend:
    movl %edx, (%r8,%r9,4)
    incl %r9d
    movl %edx, %eax
    imulq %r15, %rax
    xorl %edx, %edx
    divq %r11
    movq %rdx, %r15
    incl %ecx
    jmp .LpossibleStringCountrunloop
.LpossibleStringCountruns_done:
    cmpl %r13d, %r9d
    jl .LpossibleStringCountdp
    movq %r15, %rax  # 最小长度已经 >= k
    jmp .LpossibleStringCountret
.LpossibleStringCountdp:
    cmpl %r14d, %r13d
    jle .LpossibleStringCountdp_go
    xorl %eax, %eax  # k 大于字符串长度，无解
    jmp .LpossibleStringCountret
.LpossibleStringCountdp_go:
    leaq t3333_dp(%rip), %r8
    movq %r8, %rdi
    xorl %eax, %eax
    movl %r13d, %ecx
    rep stosl
    movl $1, (%r8)
    leaq t3333_pref(%rip), %r11
    leaq t3333_ndp(%rip), %rbp
    xorl %r10d, %r10d  # 段下标
.LpossibleStringCountdp_run:
    cmpl %r9d, %r10d
    jge .LpossibleStringCountdp_sum
    leaq t3333_runs(%rip), %rax
    movl (%rax,%r10,4), %ebx  # 本段长度
    movl $0, (%r11)
    xorl %ecx, %ecx
.LpossibleStringCountpref:
    cmpl %r13d, %ecx
    jge .LpossibleStringCountndp
    movl (%r11,%rcx,4), %eax
    addl (%r8,%rcx,4), %eax
    cmpl $1000000007, %eax
    jl .LpossibleStringCountpstore
    subl $1000000007, %eax
.LpossibleStringCountpstore:
    movl %eax, 4(%r11,%rcx,4)
    incl %ecx
    jmp .LpossibleStringCountpref
.LpossibleStringCountndp:
    xorl %ecx, %ecx
.LpossibleStringCountsloop:
    cmpl %r13d, %ecx
    jge .LpossibleStringCountadvance
    movl (%r11,%rcx,4), %eax
    movl %ecx, %edx
    subl %ebx, %edx
    jns .LpossibleStringCountlok
    xorl %edx, %edx
.LpossibleStringCountlok:
    subl (%r11,%rdx,4), %eax
    jns .LpossibleStringCountsstore
    addl $1000000007, %eax
.LpossibleStringCountsstore:
    movl %eax, (%rbp,%rcx,4)
    incl %ecx
    jmp .LpossibleStringCountsloop
.LpossibleStringCountadvance:
    movq %r8, %rdi
    movq %rbp, %rsi
    movl %r13d, %ecx
    rep movsl
    incl %r10d
    jmp .LpossibleStringCountdp_run
.LpossibleStringCountdp_sum:
    leaq t3333_dp(%rip), %r8
    xorl %eax, %eax
    xorl %ecx, %ecx
.LpossibleStringCountsumloop:
    cmpl %r13d, %ecx
    jge .LpossibleStringCountsubtract
    addl (%r8,%rcx,4), %eax
    cmpl $1000000007, %eax
    jl .LpossibleStringCountsnext
    subl $1000000007, %eax
.LpossibleStringCountsnext:
    incl %ecx
    jmp .LpossibleStringCountsumloop
.LpossibleStringCountsubtract:
    movq %r15, %rdx
    movl %eax, %ecx
    subq %rcx, %rdx
    jns .LpossibleStringCountok2
    addq $1000000007, %rdx
.LpossibleStringCountok2:
    movq %rdx, %rax
.LpossibleStringCountret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

