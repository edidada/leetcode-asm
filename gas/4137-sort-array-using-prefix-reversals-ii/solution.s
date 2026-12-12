# LeetCode 4137. Sort Array Using Prefix Reversals II
# int sortArray(int *nums, int n, int *pre, int preSize, int *cost, int costSize)
#
# n <= 8，状态数最多 8! = 40320，直接对「排列」跑 Dijkstra：
#   状态用字典序排名（Lehmer code）编码成 0..n!-1；
#   每个状态按 pre 里给出的前缀长度做反转，边权为 cost。
# 堆里存 64 位打包键 (dist << 17) | rank，rank < 40320 < 2^17。
#
# System V AMD64 ABI: rdi = nums, esi = n, rdx = pre, ecx = preSize,
#                     r8 = cost, r9 = costSize
# GAS (AT&T syntax)

    .equ    MAXST, 40320
    .equ    HEAPCAP, 400000

    .text

# long long enc_perm(const unsigned char *p, int n) —— 排列的字典序排名
.Las_enc_perm:
    xorl    %eax, %eax              # rank
    xorl    %r8d, %r8d              # i
.Las_ei:
    cmpl    %esi, %r8d
    jge     .Las_edone
    movslq  %r8d, %r9
    movzbl  (%rdi,%r9), %r10d       # p[i]
    xorl    %r11d, %r11d            # cnt
    movl    %r8d, %ecx
    incl    %ecx                    # j = i+1
.Las_ej:
    cmpl    %esi, %ecx
    jge     .Las_ejd
    movslq  %ecx, %rdx
    movzbl  (%rdi,%rdx), %edx
    cmpl    %r10d, %edx
    jge     .Las_ejn
    incl    %r11d
.Las_ejn:
    incl    %ecx
    jmp     .Las_ej
.Las_ejd:
    movl    %esi, %edx
    decl    %edx
    subl    %r8d, %edx              # n-1-i
    movslq  %edx, %rdx
    leaq    fact(%rip), %rcx
    movq    (%rcx,%rdx,8), %rcx
    imulq   %rcx, %r11
    addq    %r11, %rax
    incl    %r8d
    jmp     .Las_ei
.Las_edone:
    ret

# void dec_perm(int rank, int n, unsigned char *out)
.Las_dec_perm:
    movl    %edi, %r8d              # rank
    leaq    av(%rip), %rdi
    movq    %rdx, %r9               # out
    xorl    %ecx, %ecx
.Las_di:
    cmpl    %esi, %ecx
    jge     .Las_did
    movslq  %ecx, %rax
    movb    %cl, (%rdi,%rax)
    incl    %ecx
    jmp     .Las_di
.Las_did:
    xorl    %r10d, %r10d            # i
.Las_dl:
    cmpl    %esi, %r10d
    jge     .Las_ddone
    movl    %esi, %eax
    decl    %eax
    subl    %r10d, %eax
    movslq  %eax, %rax
    leaq    fact(%rip), %rcx
    movq    (%rcx,%rax,8), %rcx     # f
    movq    %r8, %rax
    xorl    %edx, %edx
    divq    %rcx                    # rax = idx, rdx = 余数
    movq    %rdx, %r8
    movq    %rax, %r11              # idx
    xorl    %ecx, %ecx              # pos
    xorl    %eax, %eax              # 已跳过的可用元素数
.Las_dsel:
    cmpl    %esi, %ecx
    jge     .Las_ddone
    movslq  %ecx, %rdx
    movzbl  (%rdi,%rdx), %edx
    cmpl    $255, %edx
    je      .Las_dskip
    cmpq    %r11, %rax
    je      .Las_dtake
    incl    %eax
.Las_dskip:
    incl    %ecx
    jmp     .Las_dsel
.Las_dtake:
    movb    $255, (%rdi,%rcx)
    movslq  %r10d, %rax
    movb    %dl, (%r9,%rax)
    incl    %r10d
    jmp     .Las_dl
.Las_ddone:
    ret

# void rev_prefix(const unsigned char *src, unsigned char *dst, int n, int len)
.Las_rev_prefix:
    xorl    %eax, %eax
.Las_rp1:
    cmpl    %ecx, %eax
    jge     .Las_rp1d
    movslq  %eax, %r8
    movl    %ecx, %r9d
    decl    %r9d
    subl    %eax, %r9d
    movslq  %r9d, %r9
    movzbl  (%rdi,%r9), %r10d
    movb    %r10b, (%rsi,%r8)
    incl    %eax
    jmp     .Las_rp1
.Las_rp1d:
.Las_rp2:
    cmpl    %edx, %eax
    jge     .Las_rp2d
    movslq  %eax, %r8
    movzbl  (%rdi,%r8), %r10d
    movb    %r10b, (%rsi,%r8)
    incl    %eax
    jmp     .Las_rp2
.Las_rp2d:
    ret

# void heap_push(u64 key) —— key 在 %r8，堆尾在 %r14d，堆基址在 %r15
.Las_heap_push:
    movl    %r14d, %eax
    movq    %r8, (%r15,%rax,8)
    incl    %r14d
.Las_su:
    cmpl    $0, %eax
    jle     .Las_sud
    movl    %eax, %ecx
    decl    %ecx
    shrl    $1, %ecx
    movq    (%r15,%rcx,8), %rdx
    movq    (%r15,%rax,8), %r9
    cmpq    %rdx, %r9
    jge     .Las_sud
    movq    %r9, (%r15,%rcx,8)
    movq    %rdx, (%r15,%rax,8)
    movl    %ecx, %eax
    jmp     .Las_su
.Las_sud:
    ret

# u64 heap_pop() —— 返回堆顶，堆尾在 %r14d，堆基址在 %r15
.Las_heap_pop:
    movq    (%r15), %rax
    decl    %r14d
    movq    (%r15,%r14,8), %rdx
    movq    %rdx, (%r15)
    xorl    %ecx, %ecx
.Las_sd:
    leal    1(%rcx,%rcx), %r8d
    cmpl    %r14d, %r8d
    jge     .Las_sdd
    movl    %r8d, %r9d
    leal    1(%r8), %r10d
    cmpl    %r14d, %r10d
    jge     .Las_chosen
    movq    (%r15,%r10,8), %r11
    movq    (%r15,%r9,8), %rdx
    cmpq    %rdx, %r11
    jge     .Las_chosen
    movl    %r10d, %r9d
.Las_chosen:
    movq    (%r15,%r9,8), %rdx
    movq    (%r15,%rcx,8), %r11
    cmpq    %r11, %rdx
    jge     .Las_sdd
    movq    %rdx, (%r15,%rcx,8)
    movq    %r11, (%r15,%r9,8)
    movl    %r9d, %ecx
    jmp     .Las_sd
.Las_sdd:
    ret

    .globl  sortArray
    .type   sortArray, @function
sortArray:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $40, %rsp

    movq    %rdi, 24(%rsp)          # nums
    movl    %esi, %r12d             # n
    movq    %rdx, %rbx              # pre
    movl    %ecx, %r13d             # preSize
    movq    %r8, %rbp               # cost

    # 阶乘表
    leaq    fact(%rip), %rax
    movq    $1, (%rax)
    movl    $1, %ecx
.Las_fact:
    cmpl    %r12d, %ecx
    jg      .Las_fact_done
    movq    -8(%rax,%rcx,8), %rdx
    imulq   %rcx, %rdx
    movq    %rdx, (%rax,%rcx,8)
    incl    %ecx
    jmp     .Las_fact
.Las_fact_done:

    # dist 全置 INF
    leaq    dist(%rip), %rdi
    movabsq $0x3fffffffffffffff, %rax
    movl    $MAXST, %ecx
    rep stosq

    # 起点排名
    movq    24(%rsp), %rdi
    movl    %r12d, %esi
    call    .Las_enc_perm

    leaq    dist(%rip), %r10
    movq    $0, (%r10,%rax,8)
    movq    %rax, %r8               # key = 0<<17 | start
    leaq    heap(%rip), %r15
    xorl    %r14d, %r14d
    call    .Las_heap_push

.Las_main:
    cmpl    $0, %r14d
    je      .Las_none
    call    .Las_heap_pop
    movq    %rax, %r8
    shrq    $17, %r8                # d
    movq    %rax, %r9
    andq    $0x1ffff, %r9           # 状态
    movq    %r8, (%rsp)
    movq    %r9, 8(%rsp)

    leaq    dist(%rip), %r10
    movq    (%r10,%r9,8), %rax
    cmpq    %rax, %r8
    jg      .Las_main               # 过期条目

    testq   %r9, %r9
    jz      .Las_found              # 0 号状态就是升序排列

    movl    %r9d, %edi
    movl    %r12d, %esi
    leaq    pb(%rip), %rdx
    call    .Las_dec_perm

    movl    $0, 16(%rsp)
.Las_ops:
    movl    16(%rsp), %eax
    cmpl    %r13d, %eax
    jge     .Las_main
    movslq  %eax, %rcx
    movl    (%rbx,%rcx,4), %ecx     # len = pre[j]

    leaq    pb(%rip), %rdi
    leaq    qb(%rip), %rsi
    movl    %r12d, %edx
    call    .Las_rev_prefix

    leaq    qb(%rip), %rdi
    movl    %r12d, %esi
    call    .Las_enc_perm           # rax = 新状态

    movq    %rax, %r9
    movl    16(%rsp), %eax
    movslq  %eax, %rcx
    movslq  (%rbp,%rcx,4), %rcx     # cost[j]
    movq    (%rsp), %r8
    addq    %rcx, %r8               # nd

    leaq    dist(%rip), %r10
    movq    (%r10,%r9,8), %rdx
    cmpq    %rdx, %r8
    jge     .Las_op_next
    movq    %r8, (%r10,%r9,8)
    movq    %r8, %r11
    shlq    $17, %r11
    orq     %r9, %r11
    movq    %r11, %r8
    call    .Las_heap_push

.Las_op_next:
    incl    16(%rsp)
    jmp     .Las_ops

.Las_found:
    movl    (%rsp), %eax
    jmp     .Las_ret
.Las_none:
    movl    $-1, %eax
.Las_ret:
    addq    $40, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  8
fact:
    .zero   128
dist:
    .zero   322560
heap:
    .zero   3200000
pb:
    .zero   16
qb:
    .zero   16
av:
    .zero   16

    .section .note.GNU-stack,"",@progbits
