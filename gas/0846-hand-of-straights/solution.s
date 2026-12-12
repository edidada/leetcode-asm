# LeetCode 846. Hand of Straights
# int isNStraightHand(int *hand, int handSize, int groupSize)
#
# 排序后贪心：每次从最小未用的牌开始，依次补齐 groupSize 张连续且未使用的牌。
#
# System V AMD64 ABI: rdi = hand, esi = handSize, edx = groupSize, 返回值 eax

    .text
    .globl  isNStraightHand
    .type   isNStraightHand, @function
isNStraightHand:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    %edx, %r13d

    movl    %r12d, %eax
    xorl    %edx, %edx
    divl    %r13d
    testl   %edx, %edx
    jnz     .Lhsh_no

    # 插入排序
    movl    $1, %ecx
.Lhsh_sort_i:
    cmpl    %r12d, %ecx
    jge     .Lhsh_sorted
    movslq  %ecx, %rax
    movl    (%rbx,%rax,4), %edx
    leal    -1(%rcx), %r8d
.Lhsh_sort_j:
    testl   %r8d, %r8d
    js      .Lhsh_place
    movslq  %r8d, %rax
    movl    (%rbx,%rax,4), %r9d
    cmpl    %edx, %r9d
    jle     .Lhsh_place
    movl    %r9d, 4(%rbx,%rax,4)
    decl    %r8d
    jmp     .Lhsh_sort_j
.Lhsh_place:
    leal    1(%r8), %eax
    movslq  %eax, %rax
    movl    %edx, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lhsh_sort_i
.Lhsh_sorted:

    leaq    used(%rip), %rsi
    xorl    %eax, %eax
    movl    %r12d, %ecx
.Lhsh_clr:
    testl   %ecx, %ecx
    jz      .Lhsh_clrd
    movb    $0, (%rsi)
    incq    %rsi
    decl    %ecx
    jmp     .Lhsh_clr
.Lhsh_clrd:
    leaq    used(%rip), %rsi
    xorl    %r14d, %r14d            # i
.Lhsh_main:
    cmpl    %r12d, %r14d
    jge     .Lhsh_yes
    movslq  %r14d, %rax
    cmpb    $0, (%rsi,%rax)
    jne     .Lhsh_i_next
    movb    $1, (%rsi,%rax)
    movl    (%rbx,%rax,4), %r10d    # v
    movl    $1, %r15d
.Lhsh_group:
    cmpl    %r13d, %r15d
    jge     .Lhsh_i_next
    leal    (%r10,%r15), %r11d      # 目标值
    leal    1(%r14), %ecx           # 搜索起点
.Lhsh_find:
    cmpl    %r12d, %ecx
    jge     .Lhsh_no
    movslq  %ecx, %rax
    cmpb    $0, (%rsi,%rax)
    jne     .Lhsh_fn
    movl    (%rbx,%rax,4), %edx
    cmpl    %r11d, %edx
    je      .Lhsh_take
    jl      .Lhsh_fn
    jmp     .Lhsh_no               # 已超过目标值
.Lhsh_fn:
    incl    %ecx
    jmp     .Lhsh_find
.Lhsh_take:
    movb    $1, (%rsi,%rax)
    incl    %r15d
    jmp     .Lhsh_group
.Lhsh_i_next:
    incl    %r14d
    jmp     .Lhsh_main
.Lhsh_yes:
    movl    $1, %eax
    jmp     .Lhsh_out
.Lhsh_no:
    xorl    %eax, %eax
.Lhsh_out:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   isNStraightHand, .-isNStraightHand

    .bss
    .align  4
used:
    .zero   100000

    .section .note.GNU-stack,"",@progbits
