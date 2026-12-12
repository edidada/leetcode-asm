# LeetCode 4127. Maximum Billboard Revenue
# long long maxRevenue(int *positions, int n, int *revenue, int m,
#                      int gap, int boost)
#
# 分层 DP：
#   f[i] = 只建普通广告牌时，前 i+1 座城市能取得的最大收益
#          f[i] = max(f[i-1], revenue[i] + f[p]), p 是最后一个满足
#          positions[p] <= positions[i] - gap 的下标
#   g[i] = 只建普通广告牌时，从城市 i 往后的最大收益（对称，从右往左算）
# 枚举数字广告牌建在城市 i：
#   总收益 = boost * revenue[i] + f[p2] + g[q2]
#   p2 是最后一个 positions[p2] <= positions[i] - 2*gap 的下标
#   q2 是第一个 positions[q2] >= positions[i] + 2*gap 的下标
# 答案取「不放数字广告牌」与「放数字广告牌」的较大值。
#
# System V AMD64 ABI: rdi = positions, esi = n, rdx = revenue, ecx = m,
#                     r8d = gap, r9d = boost
# GAS (AT&T syntax)

    .text
    .globl  maxRevenue
    .type   maxRevenue, @function
maxRevenue:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx              # positions
    movl    %esi, %r12d             # n
    movq    %rdx, %r13              # revenue
    movl    %r8d, %r14d             # gap
    movl    %r9d, %r15d             # boost

    leaq    f(%rip), %r10
    leaq    g(%rip), %r11

    # ---- f[i] ----
    xorl    %ebp, %ebp              # i
    movl    $-1, %r8d               # p
.Las_l1:
    cmpl    %r12d, %ebp
    jge     .Las_l1d
    movslq  %ebp, %rax
    movl    (%rbx,%rax,4), %ecx     # positions[i]
    subl    %r14d, %ecx             # positions[i] - gap
.Las_adv1:
    leal    1(%r8), %edx
    cmpl    %r12d, %edx
    jge     .Las_adv1d
    movslq  %edx, %rsi
    cmpl    %ecx, (%rbx,%rsi,4)
    jg      .Las_adv1d
    movl    %edx, %r8d
    jmp     .Las_adv1
.Las_adv1d:
    xorl    %esi, %esi              # prev = 0
    testl   %r8d, %r8d
    js      .Las_noprev1
    movslq  %r8d, %rdx
    movq    (%r10,%rdx,8), %rsi
.Las_noprev1:
    movslq  %ebp, %rdx
    movslq  (%r13,%rdx,4), %rax     # revenue[i]
    addq    %rsi, %rax
    testl   %ebp, %ebp
    jz      .Las_store1
    movslq  %ebp, %rcx
    movq    -8(%r10,%rcx,8), %rdi   # f[i-1]
    cmpq    %rax, %rdi
    jle     .Las_store1
    movq    %rdi, %rax
.Las_store1:
    movslq  %ebp, %rcx
    movq    %rax, (%r10,%rcx,8)
    incl    %ebp
    jmp     .Las_l1
.Las_l1d:

    # ---- g[i] ----
    leal    -1(%r12), %ebp          # i = n - 1
    movl    %r12d, %r8d             # q
.Las_l2:
    testl   %ebp, %ebp
    js      .Las_l2d
    movslq  %ebp, %rax
    movl    (%rbx,%rax,4), %ecx
    addl    %r14d, %ecx             # positions[i] + gap
.Las_adv2:
    leal    -1(%r8), %edx
    testl   %edx, %edx
    js      .Las_adv2d
    movslq  %edx, %rsi
    cmpl    %ecx, (%rbx,%rsi,4)
    jl      .Las_adv2d
    movl    %edx, %r8d
    jmp     .Las_adv2
.Las_adv2d:
    xorl    %esi, %esi
    cmpl    %r12d, %r8d
    jge     .Las_nonext2
    movslq  %r8d, %rdx
    movq    (%r11,%rdx,8), %rsi
.Las_nonext2:
    movslq  %ebp, %rdx
    movslq  (%r13,%rdx,4), %rax
    addq    %rsi, %rax
    leal    1(%rbp), %ecx
    cmpl    %r12d, %ecx
    jge     .Las_store2
    movslq  %ecx, %rcx
    movq    (%r11,%rcx,8), %rdi     # g[i+1]
    cmpq    %rax, %rdi
    jle     .Las_store2
    movq    %rdi, %rax
.Las_store2:
    movslq  %ebp, %rcx
    movq    %rax, (%r11,%rcx,8)
    decl    %ebp
    jmp     .Las_l2
.Las_l2d:

    # ---- af[i]：数字广告牌左侧只能放普通广告牌，间距 2*gap ----
    leaq    af(%rip), %r9
    xorl    %ebp, %ebp
    movl    $-1, %r8d
    leal    (%r14,%r14), %edi       # 2 * gap
.Las_l3:
    cmpl    %r12d, %ebp
    jge     .Las_l3d
    movslq  %ebp, %rax
    movl    (%rbx,%rax,4), %ecx
    subl    %edi, %ecx
.Las_adv3:
    leal    1(%r8), %edx
    cmpl    %r12d, %edx
    jge     .Las_adv3d
    movslq  %edx, %rsi
    cmpl    %ecx, (%rbx,%rsi,4)
    jg      .Las_adv3d
    movl    %edx, %r8d
    jmp     .Las_adv3
.Las_adv3d:
    xorl    %eax, %eax
    testl   %r8d, %r8d
    js      .Las_store3
    movslq  %r8d, %rdx
    movq    (%r10,%rdx,8), %rax
.Las_store3:
    movslq  %ebp, %rcx
    movq    %rax, (%r9,%rcx,8)
    incl    %ebp
    jmp     .Las_l3
.Las_l3d:

    # ---- bg[i]：数字广告牌右侧只能放普通广告牌，间距 2*gap ----
    leaq    bg(%rip), %r9
    leal    -1(%r12), %ebp
    movl    %r12d, %r8d
    leal    (%r14,%r14), %edi
.Las_l4:
    testl   %ebp, %ebp
    js      .Las_l4d
    movslq  %ebp, %rax
    movl    (%rbx,%rax,4), %ecx
    addl    %edi, %ecx
.Las_adv4:
    leal    -1(%r8), %edx
    testl   %edx, %edx
    js      .Las_adv4d
    movslq  %edx, %rsi
    cmpl    %ecx, (%rbx,%rsi,4)
    jl      .Las_adv4d
    movl    %edx, %r8d
    jmp     .Las_adv4
.Las_adv4d:
    xorl    %eax, %eax
    cmpl    %r12d, %r8d
    jge     .Las_store4
    movslq  %r8d, %rdx
    movq    (%r11,%rdx,8), %rax
.Las_store4:
    movslq  %ebp, %rcx
    movq    %rax, (%r9,%rcx,8)
    decl    %ebp
    jmp     .Las_l4
.Las_l4d:

    # ---- 汇总 ----
    movslq  %r12d, %rcx
    movq    -8(%r10,%rcx,8), %rdi   # 不放数字广告牌：f[n-1]
    leaq    af(%rip), %r9
    leaq    bg(%rip), %rsi
    xorl    %ebp, %ebp
.Las_l5:
    cmpl    %r12d, %ebp
    jge     .Las_l5d
    movslq  %ebp, %rcx
    movslq  (%r13,%rcx,4), %rax
    imulq   %r15, %rax              # boost * revenue[i]
    addq    (%r9,%rcx,8), %rax
    addq    (%rsi,%rcx,8), %rax
    cmpq    %rdi, %rax
    jle     .Las_l5n
    movq    %rax, %rdi
.Las_l5n:
    incl    %ebp
    jmp     .Las_l5
.Las_l5d:
    movq    %rdi, %rax

    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  8
f:
    .zero   800000
g:
    .zero   800000
af:
    .zero   800000
bg:
    .zero   800000

    .section .note.GNU-stack,"",@progbits
