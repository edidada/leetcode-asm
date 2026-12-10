# LeetCode 2100. Find Good Days to Rob the Bank
# int *goodDaysToRobBank(int *security, int securitySize, int time,
#                        int *returnSize)
# pre[i]：到 i 为止连续非递增的天数；
# suf[i]：从 i 开始连续非递减的天数；
# 当 pre[i] 与 suf[i] 都不小于 time 时，第 i 天是合适的日子。
#
# System V AMD64 ABI: rdi = security, esi = securitySize, edx = time
#                     rcx = returnSize

    .text
    .globl  goodDaysToRobBank
    .type   goodDaysToRobBank, @function
goodDaysToRobBank:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movq    %rdi, %r12              # security
    movl    %esi, %r13d             # n
    movl    %edx, %r14d             # time
    movq    %rcx, %rbx              # returnSize
    leaq    pre_buf(%rip), %rbp
    leaq    suf_buf(%rip), %r8
    leaq    days_buf(%rip), %r9

    # ---- pre ----
    movl    $0, (%rbp)
    movl    $1, %ecx
.Lgd_pre_loop:
    cmpl    %r13d, %ecx
    jge     .Lgd_pre_done
    movl    (%r12,%rcx,4), %eax
    movl    -4(%r12,%rcx,4), %edx
    cmpl    %eax, %edx
    jl      .Lgd_pre_zero           # 出现上升，连续性中断
    movl    -4(%rbp,%rcx,4), %edx
    incl    %edx
    movl    %edx, (%rbp,%rcx,4)
    jmp     .Lgd_pre_next
.Lgd_pre_zero:
    movl    $0, (%rbp,%rcx,4)
.Lgd_pre_next:
    incl    %ecx
    jmp     .Lgd_pre_loop
.Lgd_pre_done:

    # ---- suf ----
    movl    %r13d, %eax
    decl    %eax
    movl    $0, (%r8,%rax,4)
    decl    %eax
.Lgd_suf_loop:
    testl   %eax, %eax
    js      .Lgd_suf_done
    movl    (%r12,%rax,4), %edx
    movl    4(%r12,%rax,4), %esi
    cmpl    %esi, %edx
    jg      .Lgd_suf_zero           # 出现下降，连续性中断
    movl    4(%r8,%rax,4), %esi
    incl    %esi
    movl    %esi, (%r8,%rax,4)
    jmp     .Lgd_suf_next
.Lgd_suf_zero:
    movl    $0, (%r8,%rax,4)
.Lgd_suf_next:
    decl    %eax
    jmp     .Lgd_suf_loop
.Lgd_suf_done:

    # ---- 扫描答案 ----
    xorl    %ecx, %ecx              # i
    xorl    %edx, %edx              # count
.Lgd_scan:
    cmpl    %r13d, %ecx
    jge     .Lgd_scan_done
    cmpl    %r14d, (%rbp,%rcx,4)
    jl      .Lgd_scan_next
    cmpl    %r14d, (%r8,%rcx,4)
    jl      .Lgd_scan_next
    movl    %ecx, (%r9,%rdx,4)
    incl    %edx
.Lgd_scan_next:
    incl    %ecx
    jmp     .Lgd_scan
.Lgd_scan_done:
    movl    %edx, (%rbx)
    movq    %r9, %rax

    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   goodDaysToRobBank, .-goodDaysToRobBank

    .bss
    .align  4
pre_buf:
    .zero   400020
suf_buf:
    .zero   400020
days_buf:
    .zero   400020

    .section .note.GNU-stack,"",@progbits