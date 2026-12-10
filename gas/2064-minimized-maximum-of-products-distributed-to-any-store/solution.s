# LeetCode 2064. Minimized Maximum of Products Distributed to Any Store
# int minimizedMaximum(int n, int *quantities, int quantitiesSize)
# 二分答案 x，判断能否让每家店最多拿到 x 件商品：
# 每种商品需要的店数为 ceil(quantity / x)，总和不超过 n 即可行。
#
# System V AMD64 ABI: edi = n, rsi = quantities, edx = quantitiesSize

    .text
    .globl  minimizedMaximum
    .type   minimizedMaximum, @function
minimizedMaximum:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movl    %edi, %r12d             # n
    movq    %rsi, %rbx              # quantities
    movl    %edx, %r13d             # size
    xorl    %r14d, %r14d            # maximum quantity
    xorl    %ecx, %ecx
.Lmm_max_loop:
    cmpl    %r13d, %ecx
    jge     .Lmm_search_init
    movl    (%rbx,%rcx,4), %eax
    cmpl    %r14d, %eax
    jle     .Lmm_max_next
    movl    %eax, %r14d
.Lmm_max_next:
    incl    %ecx
    jmp     .Lmm_max_loop

.Lmm_search_init:
    movl    $1, %r8d                # lo
    movl    %r14d, %r9d             # hi
.Lmm_bs_loop:
    cmpl    %r9d, %r8d
    jge     .Lmm_bs_done
    movl    %r8d, %r10d
    addl    %r9d, %r10d
    shrl    $1, %r10d               # mid
    xorl    %r14d, %r14d            # stores needed
    xorl    %ecx, %ecx
.Lmm_check_loop:
    cmpl    %r13d, %ecx
    jge     .Lmm_check_done
    movl    (%rbx,%rcx,4), %eax
    leal    -1(%rax,%r10), %eax
    xorl    %edx, %edx
    divl    %r10d
    addq    %rax, %r14
    cmpq    %r12, %r14
    jg      .Lmm_too_many
    incl    %ecx
    jmp     .Lmm_check_loop
.Lmm_check_done:
    movl    %r10d, %r9d             # hi = mid
    jmp     .Lmm_bs_loop
.Lmm_too_many:
    leal    1(%r10), %r8d           # lo = mid + 1
    jmp     .Lmm_bs_loop

.Lmm_bs_done:
    movl    %r8d, %eax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minimizedMaximum, .-minimizedMaximum

    .section .note.GNU-stack,"",@progbits