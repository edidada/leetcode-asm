# LeetCode 4137. Sort Array Using Prefix Reversals II
# int sortArray(int *nums, int n, int *pre, int preSize, int *cost, int costSize)
#
# n <= 8，状态数最多 8! = 40320：把排列用 Lehmer code 编码成 0..n!-1，
# 以「排列排名」为结点跑 Dijkstra；每个状态按 pre 里的前缀长度扩展，
# 边权为对应 cost。堆用两个并行数组存 (dist, rank)，比较时先 dist 后 rank。
#
# System V AMD64: rdi = nums, esi = n, rdx = pre, ecx = preSize,
#                 r8 = cost, r9 = costSize

    .bss
    .align 8
fact:   .space 96
dist:   .space 322560
hd:     .space 3200000
hr:     .space 1600000
pb:     .space 16
qb:     .space 16
av:     .space 16

    .text

# long long enc_perm(const unsigned char *p, int n)
.Lenc_perm:
    xorl    %eax, %eax
    xorl    %r8d, %r8d
.Len1:
    cmpl    %esi, %r8d
    jge     .Len9
    movslq  %r8d, %r9
    movzbl  (%rdi,%r9), %r10d
    xorl    %r11d, %r11d
    movl    %r8d, %ecx
    incl    %ecx
.Len2:
    cmpl    %esi, %ecx
    jge     .Len3
    movslq  %ecx, %rdx
    movzbl  (%rdi,%rdx), %edx
    cmpl    %r10d, %edx
    jge     .Len4
    incl    %r11d
.Len4:
    incl    %ecx
    jmp     .Len2
.Len3:
    movl    %esi, %edx
    decl    %edx
    subl    %r8d, %edx
    movslq  %edx, %rdx
    leaq    fact(%rip), %rcx
    movq    (%rcx,%rdx,8), %rcx
    imulq   %rcx, %r11
    addq    %r11, %rax
    incl    %r8d
    jmp     .Len1
.Len9:
    ret

# void dec_perm(int rank, int n, unsigned char *out)
.Ldec_perm:
    movl    %edi, %r8d
    leaq    av(%rip), %rdi
    movq    %rdx, %r9
    xorl    %ecx, %ecx
.Lde1:
    cmpl    %esi, %ecx
    jge     .Lde2
    movslq  %ecx, %rax
    movb    %cl, (%rdi,%rax)
    incl    %ecx
    jmp     .Lde1
.Lde2:
    xorl    %r10d, %r10d
.Lde3:
    cmpl    %esi, %r10d
    jge     .Lde9
    movl    %esi, %eax
    decl    %eax
    subl    %r10d, %eax
    movslq  %eax, %rax
    leaq    fact(%rip), %rcx
    movq    (%rcx,%rax,8), %rcx
    movq    %r8, %rax
    xorl    %edx, %edx
    divq    %rcx
    movq    %rdx, %r8
    movq    %rax, %r11
    xorl    %ecx, %ecx
    xorl    %eax, %eax
.Lde4:
    cmpl    %esi, %ecx
    jge     .Lde9
    movslq  %ecx, %rdx
    movzbl  (%rdi,%rdx), %edx
    cmpb    $255, %dl
    je      .Lde5
    cmpq    %r11, %rax
    je      .Lde6
    incl    %eax
.Lde5:
    incl    %ecx
    jmp     .Lde4
.Lde6:
    movb    $255, (%rdi,%rcx)
    movslq  %r10d, %rax
    movb    %dl, (%r9,%rax)
    incl    %r10d
    jmp     .Lde3
.Lde9:
    ret

# void rev_prefix(const unsigned char *src, unsigned char *dst, int n, int len)
.Lrev_prefix:
    xorl    %eax, %eax
.Lrp1:
    cmpl    %ecx, %eax
    jge     .Lrp2
    movslq  %eax, %r8
    movl    %ecx, %r9d
    decl    %r9d
    subl    %eax, %r9d
    movslq  %r9d, %r9
    movzbl  (%rdi,%r9), %r10d
    movb    %r10b, (%rsi,%r8)
    incl    %eax
    jmp     .Lrp1
.Lrp2:
    cmpl    %edx, %eax
    jge     .Lrp9
    movslq  %eax, %r8
    movzbl  (%rdi,%r8), %r10d
    movb    %r10b, (%rsi,%r8)
    incl    %eax
    jmp     .Lrp2
.Lrp9:
    ret

# heap_push(d = r8, rank = r9)；r14 = 堆大小，r15 = hd 基址
.Lheap_push:
    movq    %r14, %rax
    incq    %r14
    movq    %r8, (%r15,%rax,8)
    leaq    hr(%rip), %rcx
    movl    %r9d, (%rcx,%rax,4)
.Lhp1:
    testq   %rax, %rax
    jz      .Lhp9
    leaq    -1(%rax), %rcx
    shrq    $1, %rcx
    movq    (%r15,%rcx,8), %rdx
    cmpq    %rdx, %r8
    jl      .Lhp3
    jg      .Lhp9
    leaq    hr(%rip), %r11
    movl    (%r11,%rcx,4), %edx
    cmpl    %edx, %r9d
    jge     .Lhp9
.Lhp3:
    movq    (%r15,%rcx,8), %rdx
    movq    (%r15,%rax,8), %r10
    movq    %r10, (%r15,%rcx,8)
    movq    %rdx, (%r15,%rax,8)
    leaq    hr(%rip), %r11
    movl    (%r11,%rcx,4), %edx
    movl    (%r11,%rax,4), %r10d
    movl    %r10d, (%r11,%rcx,4)
    movl    %edx, (%r11,%rax,4)
    movq    %rcx, %rax
    jmp     .Lhp1
.Lhp9:
    ret

# heap_pop() -> rax = dist, rdx = rank
.Lheap_pop:
    subq    $16, %rsp
    movq    (%r15), %rax
    leaq    hr(%rip), %rcx
    movl    (%rcx), %edx
    movq    %rax, (%rsp)
    movq    %rdx, 8(%rsp)
    decq    %r14
    jz      .Lho9
    movq    (%r15,%r14,8), %r8
    movq    %r8, (%r15)
    movl    (%rcx,%r14,4), %r9d
    movl    %r9d, (%rcx)
    xorl    %ecx, %ecx
.Lho1:
    leaq    1(%rcx,%rcx), %r8
    cmpq    %r14, %r8
    jge     .Lho9
    movq    %r8, %r9
    leaq    1(%r8), %r10
    cmpq    %r14, %r10
    jge     .Lho2
    movq    (%r15,%r10,8), %r11
    movq    (%r15,%r8,8), %rax
    cmpq    %rax, %r11
    jl      .Lho3
    jg      .Lho2
    leaq    hr(%rip), %rdx
    movl    (%rdx,%r10,4), %r11d
    movl    (%rdx,%r8,4), %eax
    cmpl    %eax, %r11d
    jge     .Lho2
.Lho3:
    movq    %r10, %r9
.Lho2:
    movq    (%r15,%r9,8), %r11
    movq    (%r15,%rcx,8), %rax
    cmpq    %rax, %r11
    jl      .Lho4
    jg      .Lho9
    leaq    hr(%rip), %rdx
    movl    (%rdx,%r9,4), %r11d
    movl    (%rdx,%rcx,4), %eax
    cmpl    %eax, %r11d
    jge     .Lho9
.Lho4:
    movq    (%r15,%r9,8), %r11
    movq    (%r15,%rcx,8), %rax
    movq    %r11, (%r15,%rcx,8)
    movq    %rax, (%r15,%r9,8)
    leaq    hr(%rip), %rdx
    movl    (%rdx,%r9,4), %r11d
    movl    (%rdx,%rcx,4), %eax
    movl    %r11d, (%rdx,%rcx,4)
    movl    %eax, (%rdx,%r9,4)
    movq    %r9, %rcx
    jmp     .Lho1
.Lho9:
    movq    (%rsp), %rax
    movq    8(%rsp), %rdx
    addq    $16, %rsp
    ret

    .globl sortArray
    .type sortArray, @function
sortArray:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $40, %rsp

    movq    %rdi, 24(%rsp)
    movl    %esi, %r12d
    movq    %rdx, %rbx
    movl    %ecx, %r13d
    movq    %r8, %rbp

    leaq    fact(%rip), %rax
    movq    $1, (%rax)
    movl    $1, %ecx
.Lfa1:
    cmpl    %r12d, %ecx
    jg      .Lfa2
    movq    -8(%rax,%rcx,8), %rdx
    imulq   %rcx, %rdx
    movq    %rdx, (%rax,%rcx,8)
    incl    %ecx
    jmp     .Lfa1
.Lfa2:

    leaq    dist(%rip), %rdi
    movabsq $0x3fffffffffffffff, %rax
    movl    $40320, %ecx
    rep stosq

    movq    24(%rsp), %rdi
    leaq    pb(%rip), %rsi
    xorl    %ecx, %ecx
.Lcp1:
    cmpl    %r12d, %ecx
    jge     .Lcp2
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %edx
    movb    %dl, (%rsi,%rax)
    incl    %ecx
    jmp     .Lcp1
.Lcp2:

    leaq    pb(%rip), %rdi
    movl    %r12d, %esi
    call    .Lenc_perm
    leaq    dist(%rip), %rcx
    movq    $0, (%rcx,%rax,8)

    xorl    %r8d, %r8d
    movq    %rax, %r9
    leaq    hd(%rip), %r15
    xorl    %r14d, %r14d
    call    .Lheap_push

.Lmn1:
    testq   %r14, %r14
    jz      .Lmn7
    call    .Lheap_pop
    movq    %rax, (%rsp)
    movq    %rdx, 8(%rsp)
    leaq    dist(%rip), %rcx
    cmpq    (%rcx,%rdx,8), %rax
    jg      .Lmn1
    testq   %rdx, %rdx
    jz      .Lmn6

    movl    %edx, %edi
    movl    %r12d, %esi
    leaq    pb(%rip), %rdx
    call    .Ldec_perm

    movl    $0, 16(%rsp)
.Lop1:
    movl    16(%rsp), %eax
    cmpl    %r13d, %eax
    jge     .Lmn1
    movslq  %eax, %rcx
    movl    (%rbx,%rcx,4), %ecx

    leaq    pb(%rip), %rdi
    leaq    qb(%rip), %rsi
    movl    %r12d, %edx
    call    .Lrev_prefix

    leaq    qb(%rip), %rdi
    movl    %r12d, %esi
    call    .Lenc_perm
    movq    %rax, %r9

    movl    16(%rsp), %eax
    movslq  %eax, %rcx
    movslq  (%rbp,%rcx,4), %rcx
    movq    (%rsp), %r8
    addq    %rcx, %r8

    leaq    dist(%rip), %rcx
    cmpq    (%rcx,%r9,8), %r8
    jge     .Lop2
    movq    %r8, (%rcx,%r9,8)
    call    .Lheap_push
.Lop2:
    incl    16(%rsp)
    jmp     .Lop1

.Lmn6:
    movl    (%rsp), %eax
    jmp     .Lrt
.Lmn7:
    movl    $-1, %eax
.Lrt:
    addq    $40, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size sortArray, .-sortArray

    .section .note.GNU-stack,"",@progbits
