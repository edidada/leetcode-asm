# LeetCode 3129. Find All Possible Stable Binary Arrays I
# int numberOfStableArrays(int zero, int one, int limit)
# dp0[z][o] / dp1[z][o] 分别表示以 0 / 1 结尾、用了 z 个 0 与 o 个 1 的方案数。
# 结尾连续段长度不超过 limit，转移时对同一行/列做长度不超过 limit 的前缀和。
#
# System V AMD64 ABI: edi = zero, esi = one, edx = limit, 返回值 eax

    .text
    .globl  numberOfStableArrays
    .type   numberOfStableArrays, @function
numberOfStableArrays:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $32, %rsp
    movl    %edi, %r12d             # zero
    movl    %esi, %r13d             # one
    movl    %edx, %r14d             # limit
    leal    1(%r13), %r15d          # one + 1
    movl    %r12d, %eax
    incl    %eax
    imull   %r15d, %eax             # 表长
    movl    %eax, (%rsp)
    leaq    zd0(%rip), %rdi
    movl    (%rsp), %ecx
    xorl    %eax, %eax
    cld
    rep stosl
    leaq    zd1(%rip), %rdi
    movl    (%rsp), %ecx
    xorl    %eax, %eax
    rep stosl
    leaq    zd0(%rip), %rbx
    leaq    zd1(%rip), %rbp
    xorl    %r8d, %r8d              # z
.Lnsa_zl:
    cmpl    %r12d, %r8d
    jg      .Lnsa_zd
    xorl    %r9d, %r9d              # o
.Lnsa_ol:
    cmpl    %r13d, %r9d
    jg      .Lnsa_od
    xorl    %r11d, %r11d
    testl   %r9d, %r9d
    jnz     .Lnsa_z0n
    testl   %r8d, %r8d
    jz      .Lnsa_z0s
    cmpl    %r14d, %r8d
    jg      .Lnsa_z0s
    movl    $1, %r11d
    jmp     .Lnsa_z0s
.Lnsa_z0n:
    testl   %r8d, %r8d
    jz      .Lnsa_z0s
    movl    %r14d, %r10d
    cmpl    %r8d, %r10d
    jle     .Lnsa_z0m
    movl    %r8d, %r10d
.Lnsa_z0m:
    xorl    %esi, %esi
    movl    $1, %ecx
.Lnsa_z0l:
    cmpl    %r10d, %ecx
    jg      .Lnsa_z0ld
    movl    %r8d, %eax
    subl    %ecx, %eax
    imull   %r15d, %eax
    addl    %r9d, %eax
    cltq
    movl    (%rbp,%rax,4), %edx
    addq    %rdx, %rsi
    incl    %ecx
    jmp     .Lnsa_z0l
.Lnsa_z0ld:
    movq    %rsi, %rax
    xorl    %edx, %edx
    movl    $1000000007, %edi
    divq    %rdi
    movl    %edx, %r11d
.Lnsa_z0s:
    movl    %r8d, %eax
    imull   %r15d, %eax
    addl    %r9d, %eax
    cltq
    movl    %r11d, (%rbx,%rax,4)
    xorl    %r11d, %r11d
    testl   %r8d, %r8d
    jnz     .Lnsa_z1z
    testl   %r9d, %r9d
    jz      .Lnsa_z1s
    cmpl    %r14d, %r9d
    jg      .Lnsa_z1s
    movl    $1, %r11d
    jmp     .Lnsa_z1s
.Lnsa_z1z:
    testl   %r9d, %r9d
    jz      .Lnsa_z1s
    movl    %r14d, %r10d
    cmpl    %r9d, %r10d
    jle     .Lnsa_z1m
    movl    %r9d, %r10d
.Lnsa_z1m:
    xorl    %esi, %esi
    movl    $1, %ecx
.Lnsa_z1l:
    cmpl    %r10d, %ecx
    jg      .Lnsa_z1ld
    movl    %r9d, %edi
    subl    %ecx, %edi
    movl    %r8d, %eax
    imull   %r15d, %eax
    addl    %edi, %eax
    cltq
    movl    (%rbx,%rax,4), %edx
    addq    %rdx, %rsi
    incl    %ecx
    jmp     .Lnsa_z1l
.Lnsa_z1ld:
    movq    %rsi, %rax
    xorl    %edx, %edx
    movl    $1000000007, %edi
    divq    %rdi
    movl    %edx, %r11d
.Lnsa_z1s:
    movl    %r8d, %eax
    imull   %r15d, %eax
    addl    %r9d, %eax
    cltq
    movl    %r11d, (%rbp,%rax,4)
    incl    %r9d
    jmp     .Lnsa_ol
.Lnsa_od:
    incl    %r8d
    jmp     .Lnsa_zl
.Lnsa_zd:
    movl    %r12d, %eax
    imull   %r15d, %eax
    addl    %r13d, %eax
    cltq
    movl    (%rbx,%rax,4), %r10d
    movl    (%rbp,%rax,4), %r11d
    movl    %r10d, %eax
    addl    %r11d, %eax
    cltq
    xorl    %edx, %edx
    movl    $1000000007, %edi
    divq    %rdi
    movl    %edx, %eax
    addq    $32, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   numberOfStableArrays, .-numberOfStableArrays

    .bss
    .align  4
zd0:
    .zero   161644
zd1:
    .zero   161644

    .section .note.GNU-stack,"",@progbits