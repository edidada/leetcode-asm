# LeetCode 347. Top K Frequent Elements
# int *topKFrequent(int *nums, int n, int k, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = n, edx = k, rcx = returnSize
# 开放寻址哈希统计频次，再按频次做 k 轮选择

    .text
    .globl  topKFrequent
    .type   topKFrequent, @function
topKFrequent:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp
    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # n
    movl    %edx, %r14d             # k
    movq    %rcx, %r15              # returnSize
    leaq    tk_used(%rip), %rbx
    leaq    tk_keys(%rip), %rbp
    movq    %rbx, %rdi
    xorl    %eax, %eax
    movl    $262144, %ecx
    rep stosb                       # 清空占用位图
    xorl    %ecx, %ecx
.Ltk_insert:
    cmpl    %r13d, %ecx
    jge     .Ltk_gather
    movl    (%r12,%rcx,4), %edx
    movl    $2654435761, %r11d      # 乘法散列
    movl    %edx, %eax
    imull   %r11d, %eax
    shrl    $14, %eax
    movl    %eax, %r10d
.Ltk_probe:
    cmpb    $0, (%rbx,%r10)
    je      .Ltk_new
    cmpl    %edx, (%rbp,%r10,4)
    je      .Ltk_bump
    incl    %r10d
    andl    $262143, %r10d
    jmp     .Ltk_probe
.Ltk_new:
    movb    $1, (%rbx,%r10)
    movl    %edx, (%rbp,%r10,4)
    leaq    tk_cnt(%rip), %rax
    movl    $1, (%rax,%r10,4)
    jmp     .Ltk_next
.Ltk_bump:
    leaq    tk_cnt(%rip), %rax
    incl    (%rax,%r10,4)
.Ltk_next:
    incl    %ecx
    jmp     .Ltk_insert
.Ltk_gather:
    leaq    tk_vals(%rip), %r8
    leaq    tk_freq(%rip), %r9
    leaq    tk_cnt(%rip), %rsi
    xorl    %r10d, %r10d
    xorl    %r11d, %r11d            # 去重后元素个数
.Ltk_g_loop:
    cmpl    $262144, %r10d
    jge     .Ltk_select_setup
    cmpb    $0, (%rbx,%r10)
    je      .Ltk_g_next
    movl    (%rbp,%r10,4), %eax
    movl    %eax, (%r8,%r11,4)
    movl    (%rsi,%r10,4), %eax
    movl    %eax, (%r9,%r11,4)
    incl    %r11d
.Ltk_g_next:
    incl    %r10d
    jmp     .Ltk_g_loop
.Ltk_select_setup:
    leaq    tk_res(%rip), %r8
    xorl    %ebx, %ebx              # 结果个数
    xorl    %ebp, %ebp              # 轮次
.Ltk_round:
    cmpl    %r14d, %ebp
    jge     .Ltk_done
    xorl    %eax, %eax
    movl    $-1, %edx               # 最优下标
    movl    $-1, %esi               # 最优频次
.Ltk_find:
    cmpl    %r11d, %eax
    jge     .Ltk_take
    movl    (%r9,%rax,4), %edi
    cmpl    %esi, %edi
    jle     .Ltk_f_next
    movl    %edi, %esi
    movl    %eax, %edx
.Ltk_f_next:
    incl    %eax
    jmp     .Ltk_find
.Ltk_take:
    leaq    tk_vals(%rip), %rcx
    movl    (%rcx,%rdx,4), %eax
    movl    %eax, (%r8,%rbx,4)
    incl    %ebx
    movl    $-1, (%r9,%rdx,4)       # 已取走
    incl    %ebp
    jmp     .Ltk_round
.Ltk_done:
    movl    %ebx, (%r15)
    movq    %r8, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   topKFrequent, .-topKFrequent

    .bss
    .align  16
tk_keys:
    .zero   1048576
tk_cnt:
    .zero   1048576
tk_used:
    .zero   262144
tk_vals:
    .zero   1048576
tk_freq:
    .zero   1048576
tk_res:
    .zero   1048576

    .section .note.GNU-stack,"",@progbits