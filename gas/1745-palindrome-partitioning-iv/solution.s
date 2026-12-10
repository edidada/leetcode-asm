# LeetCode 1745. Palindrome Partitioning IV
# bool checkPartitioning(char *s)
# 预处理所有子串是否回文，再枚举两个切分点，判断三段是否都为回文。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  checkPartitioning
    .type   checkPartitioning, @function
checkPartitioning:
    pushq   %r12
    movq    %rdi, %r12              # s

    # 求长度
    xorl    %r8d, %r8d
.Lcp_len_loop:
    cmpb    $0, (%r12,%r8)
    je      .Lcp_len_done
    incl    %r8d
    jmp     .Lcp_len_loop
.Lcp_len_done:
    cmpl    $3, %r8d
    jl      .Lcp_false

    leaq    pp_table(%rip), %r9
    leaq    pp_suffix(%rip), %r10

    # DP：table[i][j] 表示 s[i..j] 是否回文
    movl    %r8d, %ecx
    decl    %ecx                    # i = n-1
.Lcp_outer:
    testl   %ecx, %ecx
    js      .Lcp_suffix
    movl    %ecx, %edx              # j = i
.Lcp_inner:
    cmpl    %r8d, %edx
    jge     .Lcp_next_i

    movzbl  (%r12,%rcx), %eax
    movzbl  (%r12,%rdx), %r11d
    cmpl    %r11d, %eax
    jne     .Lcp_store0

    movl    %edx, %eax
    subl    %ecx, %eax
    cmpl    $2, %eax
    jl      .Lcp_store1

    leal    1(%rcx), %eax
    imull   %r8d, %eax
    addl    %edx, %eax
    decl    %eax
    cmpb    $0, (%r9,%rax)
    je      .Lcp_store0

.Lcp_store1:
    movl    %ecx, %eax
    imull   %r8d, %eax
    addl    %edx, %eax
    movb    $1, (%r9,%rax)
    jmp     .Lcp_cont

.Lcp_store0:
    movl    %ecx, %eax
    imull   %r8d, %eax
    addl    %edx, %eax
    movb    $0, (%r9,%rax)
.Lcp_cont:
    incl    %edx
    jmp     .Lcp_inner

.Lcp_next_i:
    decl    %ecx
    jmp     .Lcp_outer

    # suffix[j] = table[j][n-1]
.Lcp_suffix:
    xorl    %ecx, %ecx
.Lcp_suffix_loop:
    cmpl    %r8d, %ecx
    jge     .Lcp_check
    movl    %ecx, %eax
    imull   %r8d, %eax
    addl    %r8d, %eax
    decl    %eax
    movzbl  (%r9,%rax), %edx
    movb    %dl, (%r10,%rcx)
    incl    %ecx
    jmp     .Lcp_suffix_loop

    # 枚举第一段结尾 i 与第二段结尾 j
.Lcp_check:
    movl    $1, %ecx
.Lcp_check_i:
    movl    %r8d, %eax
    subl    $2, %eax
    cmpl    %eax, %ecx
    jg      .Lcp_false

    movl    %ecx, %eax
    decl    %eax
    cmpb    $0, (%r9,%rax)          # table[0][i-1]
    je      .Lcp_next_i2

    leal    1(%rcx), %edx
.Lcp_check_j:
    cmpl    %r8d, %edx
    jge     .Lcp_next_i2

    movl    %ecx, %eax
    imull   %r8d, %eax
    addl    %edx, %eax
    decl    %eax
    cmpb    $0, (%r9,%rax)          # table[i][j-1]
    je      .Lcp_next_j

    cmpb    $0, (%r10,%rdx)         # table[j][n-1]
    jne     .Lcp_true

.Lcp_next_j:
    incl    %edx
    jmp     .Lcp_check_j

.Lcp_next_i2:
    incl    %ecx
    jmp     .Lcp_check_i

.Lcp_true:
    movl    $1, %eax
    popq    %r12
    ret
.Lcp_false:
    xorl    %eax, %eax
    popq    %r12
    ret
    .size   checkPartitioning, .-checkPartitioning

    .bss
    .align  4
pp_table:
    .zero   4000000
pp_suffix:
    .zero   2000

    .section .note.GNU-stack,"",@progbits