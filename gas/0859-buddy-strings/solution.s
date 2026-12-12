# LeetCode 859. Buddy Strings
# int buddyStrings(char *s, char *goal)
#
# 长度必须相同。若两串相同，则需要存在重复字符才能交换；
# 否则必须恰好两处不同，且交叉相等。
#
# System V AMD64 ABI: rdi = s, rsi = goal, 返回值 eax

    .text
    .globl  buddyStrings
    .type   buddyStrings, @function
buddyStrings:
    # 比较长度
    xorl    %ecx, %ecx
.Lbs_l1:
    movzbl  (%rdi,%rcx), %eax
    testl   %eax, %eax
    jz      .Lbs_d1
    incl    %ecx
    jmp     .Lbs_l1
.Lbs_d1:
    movl    %ecx, %r8d
    xorl    %ecx, %ecx
.Lbs_l2:
    movzbl  (%rsi,%rcx), %eax
    testl   %eax, %eax
    jz      .Lbs_d2
    incl    %ecx
    jmp     .Lbs_l2
.Lbs_d2:
    cmpl    %r8d, %ecx
    jne     .Lbs_no

    xorl    %ecx, %ecx
    xorl    %r8d, %r8d              # 不匹配数
    movl    $-1, %r9d
    movl    $-1, %r10d
.Lbs_scan:
    movzbl  (%rdi,%rcx), %eax
    testl   %eax, %eax
    jz      .Lbs_end
    movzbl  (%rsi,%rcx), %edx
    cmpl    %edx, %eax
    je      .Lbs_nx
    incl    %r8d
    cmpl    $1, %r8d
    jne     .Lbs_s2
    movl    %ecx, %r9d
    jmp     .Lbs_nx
.Lbs_s2:
    cmpl    $2, %r8d
    jne     .Lbs_no
    movl    %ecx, %r10d
.Lbs_nx:
    incl    %ecx
    jmp     .Lbs_scan
.Lbs_end:
    cmpl    $0, %r8d
    je      .Lbs_zero
    cmpl    $2, %r8d
    jne     .Lbs_no
    movslq  %r9d, %rax
    movzbl  (%rdi,%rax), %edx       # s[i]
    movslq  %r10d, %rax
    movzbl  (%rsi,%rax), %eax       # goal[j]
    cmpl    %eax, %edx
    jne     .Lbs_no
    movslq  %r10d, %rax
    movzbl  (%rdi,%rax), %edx       # s[j]
    movslq  %r9d, %rax
    movzbl  (%rsi,%rax), %eax       # goal[i]
    cmpl    %eax, %edx
    jne     .Lbs_no
    movl    $1, %eax
    ret
.Lbs_zero:
    # 是否存在重复字符
    leaq    seen(%rip), %r8
    xorl    %r9d, %r9d
.Lbs_zc:
    movb    $0, (%r8,%r9)
    incl    %r9d
    cmpl    $256, %r9d
    jl      .Lbs_zc
    xorl    %ecx, %ecx
.Lbs_zs:
    movzbl  (%rdi,%rcx), %eax
    testl   %eax, %eax
    jz      .Lbs_no
    movb    (%r8,%rax), %dl
    testb   %dl, %dl
    jnz     .Lbs_yes
    movb    $1, (%r8,%rax)
    incl    %ecx
    jmp     .Lbs_zs
.Lbs_yes:
    movl    $1, %eax
    ret
.Lbs_no:
    xorl    %eax, %eax
    ret
    .size   buddyStrings, .-buddyStrings

    .bss
seen:
    .zero   256

    .section .note.GNU-stack,"",@progbits