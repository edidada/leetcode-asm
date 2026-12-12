# LeetCode 787. Cheapest Flights Within K Stops
# int findCheapestPrice(int n, int **flights, int flightsSize, int *flightsColSize,
#                       int src, int dst, int k)
#
# Bellman-Ford：每轮用上一轮的 dist 做松弛，最多 k+1 轮（中转 k 次即 k+1 条边）。
#
# System V AMD64 ABI: edi = n, rsi = flights, edx = flightsSize,
#                     rcx = flightsColSize, r8d = src, r9d = dst, [rsp+64] = k

    .text
    .globl  findCheapestPrice
    .type   findCheapestPrice, @function
findCheapestPrice:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movl    %edi, %r12d             # n
    movq    %rsi, %rbx              # flights
    movl    %edx, %r13d             # flightsSize
    movl    %r8d, %r14d             # src
    movl    %r9d, %r15d             # dst
    movl    64(%rsp), %ebp          # k（第 7 个参数）

    leaq    d0(%rip), %rdi
    movl    %r12d, %ecx
    movl    $100000000, %eax        # INF
.Lfc_clr0:
    movl    %eax, (%rdi)
    addq    $4, %rdi
    decl    %ecx
    jnz     .Lfc_clr0
    leaq    d0(%rip), %rdi
    movslq  %r14d, %rax
    movl    $0, (%rdi,%rax,4)

    xorl    %r10d, %r10d            # 轮次
.Lfc_iter:
    cmpl    %ebp, %r10d
    jg      .Lfc_done
    # 复制 d0 -> d1
    leaq    d0(%rip), %rsi
    leaq    d1(%rip), %rdi
    movl    %r12d, %ecx
.Lfc_cp:
    movl    (%rsi), %eax
    movl    %eax, (%rdi)
    addq    $4, %rsi
    addq    $4, %rdi
    decl    %ecx
    jnz     .Lfc_cp

    # 松弛所有边
    xorl    %ecx, %ecx
.Lfc_relax:
    cmpl    %r13d, %ecx
    jge     .Lfc_relax_done
    movslq  %ecx, %rax
    movq    (%rbx,%rax,8), %rsi     # flights[i]
    movslq  (%rsi), %rdx            # u
    movslq  4(%rsi), %rdi           # v
    movl    8(%rsi), %r8d           # w
    leaq    d0(%rip), %rsi
    movl    (%rsi,%rdx,4), %eax
    cmpl    $100000000, %eax
    je      .Lfc_next
    addl    %r8d, %eax
    leaq    d1(%rip), %rsi
    cmpl    (%rsi,%rdi,4), %eax
    jge     .Lfc_next
    movl    %eax, (%rsi,%rdi,4)
.Lfc_next:
    incl    %ecx
    jmp     .Lfc_relax

.Lfc_relax_done:
    # 把 d1 拷回 d0
    leaq    d1(%rip), %rsi
    leaq    d0(%rip), %rdi
    movl    %r12d, %ecx
.Lfc_cpb:
    movl    (%rsi), %eax
    movl    %eax, (%rdi)
    addq    $4, %rsi
    addq    $4, %rdi
    decl    %ecx
    jnz     .Lfc_cpb
    incl    %r10d
    jmp     .Lfc_iter

.Lfc_done:
    leaq    d0(%rip), %rsi
    movslq  %r15d, %rax
    movl    (%rsi,%rax,4), %eax
    cmpl    $100000000, %eax
    jl      .Lfc_out
    movl    $-1, %eax
.Lfc_out:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   findCheapestPrice, .-findCheapestPrice

    .bss
    .align  4
d0:
    .zero   512
d1:
    .zero   512

    .section .note.GNU-stack,"",@progbits
