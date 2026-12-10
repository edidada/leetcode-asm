# LeetCode 1573. Number of Ways to Split a String
# int numWays(char *s)
# 三段中 1 的个数必须相等。若 1 的总数不是 3 的倍数则无解；若没有 1，
# 答案是 C(n-1, 2)。否则第一刀可以在第 part 个 1 之后的零区间内选择，
# 第二刀同理，答案为两段可选位置数之积，对 1e9+7 取模。
#
# System V AMD64 ABI: rdi = s

    .text
    .globl  numWays
    .type   numWays, @function
numWays:
    xorl    %ecx, %ecx              # 下标
    xorl    %r8d, %r8d              # 1 的总数
.Lnw_count:
    movb    (%rdi,%rcx), %al
    testb   %al, %al
    jz      .Lnw_count_done
    cmpb    $49, %al                # '1'
    jne     .Lnw_count_next
    incl    %r8d
.Lnw_count_next:
    incl    %ecx
    jmp     .Lnw_count

.Lnw_count_done:
    movl    %r8d, %eax
    xorl    %edx, %edx
    movl    $3, %r9d
    divl    %r9d
    testl   %edx, %edx
    jnz     .Lnw_zero
    testl   %r8d, %r8d
    jnz     .Lnw_split

    # 没有 1：在 n-1 个空隙中选 2 个
    movl    %ecx, %eax
    subl    $1, %eax
    movl    %ecx, %r8d
    subl    $2, %r8d
    imulq   %r8, %rax
    shrq    $1, %rax
    movq    $1000000007, %rcx
    xorl    %edx, %edx
    divq    %rcx
    movl    %edx, %eax
    ret

.Lnw_split:
    movl    %eax, %r9d              # part = 1 的总数 / 3
    xorl    %ecx, %ecx              # 下标
    xorl    %r10d, %r10d            # 已见 1 的个数
.Lnw_find_first:
    movb    (%rdi,%rcx), %al
    testb   %al, %al
    jz      .Lnw_zero
    cmpb    $49, %al
    jne     .Lnw_first_next
    incl    %r10d
    cmpl    %r9d, %r10d
    je      .Lnw_first_at
.Lnw_first_next:
    incl    %ecx
    jmp     .Lnw_find_first
.Lnw_first_at:
    incl    %ecx
    xorl    %r11d, %r11d            # 第 part 个 1 之后的零个数
.Lnw_first_zeros:
    movb    (%rdi,%rcx), %al
    cmpb    $49, %al
    je      .Lnw_first_done
    incl    %r11d
    incl    %ecx
    jmp     .Lnw_first_zeros
.Lnw_first_done:
    incl    %r11d                   # 第一刀的可选位置数
    leal    (%r9,%r9), %r8d         # 2 * part

.Lnw_find_second:
    movb    (%rdi,%rcx), %al
    testb   %al, %al
    jz      .Lnw_zero
    cmpb    $49, %al
    jne     .Lnw_second_next
    incl    %r10d
    cmpl    %r8d, %r10d
    je      .Lnw_second_at
.Lnw_second_next:
    incl    %ecx
    jmp     .Lnw_find_second
.Lnw_second_at:
    incl    %ecx
    xorl    %edx, %edx              # 第 2*part 个 1 之后的零个数
.Lnw_second_zeros:
    movb    (%rdi,%rcx), %al
    cmpb    $49, %al
    je      .Lnw_second_done
    incl    %edx
    incl    %ecx
    jmp     .Lnw_second_zeros
.Lnw_second_done:
    incl    %edx
    movl    %r11d, %eax
    imulq   %rdx, %rax
    movq    $1000000007, %rcx
    xorl    %edx, %edx
    divq    %rcx
    movl    %edx, %eax
    ret

.Lnw_zero:
    xorl    %eax, %eax
    ret
    .size   numWays, .-numWays

    .section .note.GNU-stack,"",@progbits