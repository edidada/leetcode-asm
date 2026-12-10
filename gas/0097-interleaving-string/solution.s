# LeetCode 97. Interleaving String
# int isInterleave(char *s1, char *s2, char *s3)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s1, rsi = s2, rdx = s3
# 二维布尔 DP（静态 256x256 表，行跨度 1024 字节）

    .text
    .globl  isInterleave
    .type   isInterleave, @function
isInterleave:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    pushq   %rbp
    subq    $8, %rsp
    movq    %rdi, %r12              # s1
    movq    %rsi, %r13              # s2
    movq    %rdx, %r14              # s3
    xorl    %r15d, %r15d
.Lil_l1:
    cmpb    $0, (%r12,%r15)
    je      .Lil_l1_done
    incl    %r15d
    jmp     .Lil_l1
.Lil_l1_done:
    xorl    %ebp, %ebp
.Lil_l2:
    cmpb    $0, (%r13,%rbp)
    je      .Lil_l2_done
    incl    %ebp
    jmp     .Lil_l2
.Lil_l2_done:
    xorl    %ecx, %ecx
.Lil_l3:
    cmpb    $0, (%r14,%rcx)
    je      .Lil_l3_done
    incl    %ecx
    jmp     .Lil_l3
.Lil_l3_done:
    movl    %r15d, %eax
    addl    %ebp, %eax
    cmpl    %ecx, %eax
    jne     .Lil_fail              # 长度不匹配
    leaq    il_dp(%rip), %r8
    movl    $1, (%r8)              # dp[0][0] = 1
    xorl    %ecx, %ecx
.Lil_row0:
    cmpl    %ebp, %ecx
    jge     .Lil_rows
    movl    (%r8,%rcx,4), %eax
    movzbl  (%r13,%rcx), %edx
    cmpb    (%r14,%rcx), %dl
    jne     .Lil_row0_zero
    testl   %eax, %eax
    jz      .Lil_row0_zero
    movl    $1, 4(%r8,%rcx,4)
    incl    %ecx
    jmp     .Lil_row0
.Lil_row0_zero:
    movl    $0, 4(%r8,%rcx,4)
    incl    %ecx
    jmp     .Lil_row0
.Lil_rows:
    movl    $1, %ecx
.Lil_i:
    cmpl    %r15d, %ecx
    jg      .Lil_finish
    movl    %ecx, %eax
    shll    $10, %eax               # 行偏移 i * 1024
    leaq    (%r8,%rax), %rbx
    movl    -1024(%rbx), %eax       # dp[i-1][0]
    movl    %ecx, %edx
    decl    %edx
    movzbl  (%r12,%rdx), %r9d
    cmpb    (%r14,%rdx), %r9b
    jne     .Lil_i_zero
    testl   %eax, %eax
    jz      .Lil_i_zero
    movl    $1, (%rbx)
    jmp     .Lil_j_setup
.Lil_i_zero:
    movl    $0, (%rbx)
.Lil_j_setup:
    movl    $1, %r11d
.Lil_j:
    cmpl    %ebp, %r11d
    jg      .Lil_next_i
    movl    %ecx, %edx
    addl    %r11d, %edx
    decl    %edx                    # s3 上位置 i + j - 1
    movl    -4(%rbx,%r11,4), %eax   # dp[i][j-1]
    movzbl  -1(%r13,%r11), %r9d     # s2[j-1]
    cmpb    (%r14,%rdx), %r9b
    jne     .Lil_try_up
    testl   %eax, %eax
    jnz     .Lil_set_one
.Lil_try_up:
    movl    -1024(%rbx,%r11,4), %eax  # dp[i-1][j]
    movl    %ecx, %edx
    addl    %r11d, %edx
    decl    %edx
    movl    %ecx, %r10d
    decl    %r10d
    movzbl  (%r12,%r10), %r9d       # s1[i-1]
    cmpb    (%r14,%rdx), %r9b
    jne     .Lil_set_zero
    testl   %eax, %eax
    jz      .Lil_set_zero
.Lil_set_one:
    movl    $1, (%rbx,%r11,4)
    jmp     .Lil_j_next
.Lil_set_zero:
    movl    $0, (%rbx,%r11,4)
.Lil_j_next:
    incl    %r11d
    jmp     .Lil_j
.Lil_next_i:
    incl    %ecx
    jmp     .Lil_i
.Lil_finish:
    movslq  %r15d, %rax
    shlq    $10, %rax
    movslq  %ebp, %rdx
    shlq    $2, %rdx
    addq    %rdx, %rax
    movl    (%r8,%rax), %eax
    jmp     .Lil_out
.Lil_fail:
    xorl    %eax, %eax
.Lil_out:
    addq    $8, %rsp
    popq    %rbp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   isInterleave, .-isInterleave

    .bss
    .align  16
il_dp:
    .zero   262144

    .section .note.GNU-stack,"",@progbits