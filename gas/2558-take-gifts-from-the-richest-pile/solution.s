# LeetCode 2558. Take Gifts From the Richest Pile
# long long pickGifts(int *gifts, int giftsSize, int k)
# 原地建大顶堆，每次把堆顶 x 替换为 floor(sqrt(x))，堆顶变成 1 时提前结束。
# 用整数二分求平方根，避免浮点运算。
#
# System V AMD64 ABI: rdi = gifts, esi = giftsSize, edx = k, 返回值 rax

    .text
    .globl  pickGifts
    .type   pickGifts, @function
pickGifts:
    movl    %edx, %edx              # k 零扩展
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %edx, %r14d

    movl    %r13d, %ebx
    sarl    $1, %ebx
    decl    %ebx
.Lpg_build:
    cmpl    $0, %ebx
    jl      .Lpg_built
    movq    %r12, %rdi
    movl    %r13d, %esi
    movl    %ebx, %edx
    call    .Lmx_sift
    decl    %ebx
    jmp     .Lpg_build
.Lpg_built:
    xorl    %ebp, %ebp              # 总和
    xorl    %ecx, %ecx
.Lpg_sum:
    cmpl    %r13d, %ecx
    jge     .Lpg_sum_done
    movl    (%r12,%rcx,4), %eax
    addq    %rax, %rbp
    incl    %ecx
    jmp     .Lpg_sum
.Lpg_sum_done:
.Lpg_op:
    testl   %r14d, %r14d
    jle     .Lpg_done
    movl    (%r12), %ebx            # 当前最大值
    cmpl    $1, %ebx
    jle     .Lpg_done               # 全为 1 后不再变化
    movl    %ebx, %edi
    call    .Lsq_int                # eax = floor(sqrt(old))
    movl    %ebx, %ecx
    subl    %eax, %ecx
    movl    %ecx, %ecx              # 零扩展
    subq    %rcx, %rbp              # 总和减少 old - new
    movl    %eax, (%r12)
    movq    %r12, %rdi
    movl    %r13d, %esi
    xorl    %edx, %edx
    call    .Lmx_sift
    decl    %r14d
    jmp     .Lpg_op
.Lpg_done:
    movq    %rbp, %rax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   pickGifts, .-pickGifts

# sq_int(int v) —— 整数二分求 floor(sqrt(v))，v <= 1e9
.Lsq_int:
    movl    %edi, %edx              # v
    xorl    %eax, %eax              # lo
    movl    $31623, %ecx            # hi
.Lsq_loop:
    cmpl    %ecx, %eax
    jge     .Lsq_done
    leal    1(%rax,%rcx), %r8d
    shrl    $1, %r8d                # mid
    movl    %r8d, %r9d
    imull   %r9d, %r9d
    cmpl    %edx, %r9d
    jle     .Lsq_go
    leal    -1(%r8), %ecx
    jmp     .Lsq_loop
.Lsq_go:
    movl    %r8d, %eax
    jmp     .Lsq_loop
.Lsq_done:
    ret

# mx_sift(int *heap, int n, int i) —— 大顶堆下沉
.Lmx_sift:
    movl    %esi, %esi
    movl    %edx, %edx
.Lmx_outer:
    movl    %edx, %eax
    addl    %eax, %eax
    incl    %eax
    cmpl    %esi, %eax
    jge     .Lmx_done
    movl    %eax, %r8d
    leal    1(%rax), %r9d
    cmpl    %esi, %r9d
    jge     .Lmx_cmp
    movl    (%rdi,%r9,4), %r10d
    movl    (%rdi,%rax,4), %r11d
    cmpl    %r11d, %r10d
    jle     .Lmx_cmp
    movl    %r9d, %r8d
.Lmx_cmp:
    movl    (%rdi,%rdx,4), %r10d
    movl    (%rdi,%r8,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lmx_done
    movl    %r11d, (%rdi,%rdx,4)
    movl    %r10d, (%rdi,%r8,4)
    movl    %r8d, %edx
    jmp     .Lmx_outer
.Lmx_done:
    ret

    .section .note.GNU-stack,"",@progbits