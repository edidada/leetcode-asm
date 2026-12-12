# LeetCode 825. Friends Of Appropriate Ages
# int numFriendRequests(int *ages, int agesSize)
#
# 对每个年龄 a，可以发请求的对象年龄 b 满足 b > a/2 + 7 且 b <= a。
# 用年龄频次 + 前缀和，一次统计。
#
# System V AMD64 ABI: rdi = ages, esi = agesSize, 返回值 eax

    .text
    .globl  numFriendRequests
    .type   numFriendRequests, @function
numFriendRequests:
    pushq   %rbx
    leaq    cnt(%rip), %rbx
    xorl    %eax, %eax
    movl    $242, %ecx
.Lfr_clr:
    movl    $0, (%rbx)
    addq    $4, %rbx
    decl    %ecx
    jnz     .Lfr_clr

    leaq    cnt(%rip), %rbx
    xorl    %ecx, %ecx
.Lfr_count:
    cmpl    %esi, %ecx
    jge     .Lfr_prefix
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %eax
    incl    (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lfr_count

.Lfr_prefix:
    leaq    pre(%rip), %r8
    xorl    %ecx, %ecx
    xorl    %r9d, %r9d
.Lfr_pl:
    cmpl    $121, %ecx
    jge     .Lfr_sum
    movl    (%rbx,%rcx,4), %eax
    addl    %eax, %r9d
    movl    %r9d, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lfr_pl

.Lfr_sum:
    xorl    %r9d, %r9d              # 答案
    movl    $1, %ecx
.Lfr_sl:
    cmpl    $121, %ecx
    jge     .Lfr_done
    movl    (%rbx,%rcx,4), %eax
    testl   %eax, %eax
    jz      .Lfr_next
    # lo = ecx/2 + 7
    movl    %ecx, %edx
    shrl    $1, %edx
    addl    $7, %edx
    # 允许 b in (lo, ecx] -> 数量 = pre[ecx] - pre[lo]，再去掉自己
    movl    (%r8,%rcx,4), %r10d
    cmpl    $0, %edx
    jl      .Lfr_nolow
    movslq  %edx, %r11
    subl    (%r8,%r11,4), %r10d
    jmp     .Lfr_sub1
.Lfr_nolow:
.Lfr_sub1:
    subl    $1, %r10d
    testl   %r10d, %r10d
    jle     .Lfr_next
    imull   %r10d, %eax
    addl    %eax, %r9d
.Lfr_next:
    incl    %ecx
    jmp     .Lfr_sl
.Lfr_done:
    movl    %r9d, %eax
    popq    %rbx
    ret
    .size   numFriendRequests, .-numFriendRequests

    .bss
    .align  4
cnt:
    .zero   484
pre:
    .zero   484

    .section .note.GNU-stack,"",@progbits
