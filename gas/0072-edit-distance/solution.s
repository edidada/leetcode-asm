# LeetCode 72. Edit Distance
# int editDistance(char *word1, char *word2)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = word1, rsi = word2，返回值 eax
# 二维 DP（静态 256x256 表，行跨度 1024 字节）

    .text
    .globl  editDistance
    .type   editDistance, @function
editDistance:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movq    %rsi, %r13
    xorl    %r14d, %r14d
.Led_l1:
    cmpb    $0, (%r12,%r14)
    je      .Led_l1_done
    incl    %r14d
    jmp     .Led_l1
.Led_l1_done:
    xorl    %r15d, %r15d
.Led_l2:
    cmpb    $0, (%r13,%r15)
    je      .Led_l2_done
    incl    %r15d
    jmp     .Led_l2
.Led_l2_done:
    leaq    ed_dp(%rip), %r8
    xorl    %ecx, %ecx
.Led_row0:
    cmpl    %r15d, %ecx
    jg      .Led_rows
    movl    %ecx, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Led_row0
.Led_rows:
    leaq    1024(%r8), %rbx         # 第 1 行基址
    movl    $1, %ecx
.Led_i:
    cmpl    %r14d, %ecx
    jg      .Led_done
    movl    %ecx, (%rbx)            # dp[i][0] = i
    movl    $1, %r10d
.Led_j:
    cmpl    %r15d, %r10d
    jg      .Led_next_row
    movl    %ecx, %eax
    decl    %eax
    movzbl  (%r12,%rax), %edx       # word1[i-1]
    movl    %r10d, %eax
    decl    %eax
    movzbl  (%r13,%rax), %edi       # word2[j-1]
    movl    -1028(%rbx,%r10,4), %r9d  # 替换 / 匹配
    cmpl    %edi, %edx
    je      .Led_cost_ok
    incl    %r9d
.Led_cost_ok:
    movl    -1024(%rbx,%r10,4), %eax  # 删除
    incl    %eax
    cmpl    %r9d, %eax
    jge     .Led_third
    movl    %eax, %r9d
.Led_third:
    movl    -4(%rbx,%r10,4), %eax   # 插入
    incl    %eax
    cmpl    %r9d, %eax
    jge     .Led_store
    movl    %eax, %r9d
.Led_store:
    movl    %r9d, (%rbx,%r10,4)
    incl    %r10d
    jmp     .Led_j
.Led_next_row:
    addq    $1024, %rbx
    incl    %ecx
    jmp     .Led_i
.Led_done:
    movslq  %r14d, %rax
    shlq    $10, %rax
    movslq  %r15d, %rdx
    shlq    $2, %rdx
    addq    %rdx, %rax
    movl    (%r8,%rax), %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   editDistance, .-editDistance

    .bss
    .align  16
ed_dp:
    .zero   262144

    .section .note.GNU-stack,"",@progbits