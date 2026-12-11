# LeetCode 2594. Minimum Time to Repair Cars
# long long repairCars(int *ranks, int ranksSize, int cars)
# 二分答案时间 T：机械师 rank 在 T 时间内能修 floor(sqrt(T / rank)) 辆车。
# 若所有机械师修车数之和 >= cars，则 T 可行。上界取 minRank * cars^2。
#
# System V AMD64 ABI: rdi = ranks, esi = ranksSize, edx = cars, 返回值 rax

    .text
    .globl  repairCars
    .type   repairCars, @function
repairCars:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %edx, %r14d             # cars

    movl    (%r12), %ebx            # 最小 rank
    movl    $1, %ecx
.Lrc_min_loop:
    cmpl    %r13d, %ecx
    jge     .Lrc_min_done
    movl    (%r12,%rcx,4), %eax
    cmpl    %ebx, %eax
    jge     .Lrc_min_next
    movl    %eax, %ebx
.Lrc_min_next:
    incl    %ecx
    jmp     .Lrc_min_loop
.Lrc_min_done:
    movslq  %ebx, %rax
    movslq  %r14d, %rcx
    imulq   %rcx, %rax
    imulq   %rcx, %rax              # hi = minRank * cars * cars
    movq    %rax, %rbp
    xorl    %r15d, %r15d            # lo = 0
.Lrc_bs:
    cmpq    %rbp, %r15
    jge     .Lrc_done
    movq    %r15, %rbx
    addq    %rbp, %rbx
    shrq    $1, %rbx                # mid
    movq    %r12, %rdi
    movl    %r13d, %esi
    movq    %rbx, %rdx
    movl    %r14d, %ecx
    call    .Lrc_count
    movslq  %r14d, %rdx
    cmpq    %rdx, %rax
    jge     .Lrc_feasible
    leaq    1(%rbx), %r15
    jmp     .Lrc_bs
.Lrc_feasible:
    movq    %rbx, %rbp
    jmp     .Lrc_bs
.Lrc_done:
    movq    %r15, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   repairCars, .-repairCars

# rc_count(int *ranks, int n, long long t, long long limit)
# 返回在时间 t 内所有机械师能修的车辆总数（达到 limit 后提前停止）
.Lrc_count:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp
    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %rdx, %r14              # t
    movq    %rcx, %rbp              # limit
    xorl    %ebx, %ebx              # 总数
    xorl    %r15d, %r15d            # 下标
.Lrc_cnt_loop:
    cmpl    %r13d, %r15d
    jge     .Lrc_cnt_done
    movl    (%r12,%r15,4), %r8d
    movq    %r14, %rax
    xorl    %edx, %edx
    divq    %r8                     # t / rank
    movq    %rax, %rdi
    call    .Lisqrt64               # floor(sqrt(t / rank))
    addq    %rax, %rbx
    cmpq    %rbp, %rbx
    jge     .Lrc_cnt_done
    incl    %r15d
    jmp     .Lrc_cnt_loop
.Lrc_cnt_done:
    movq    %rbx, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

# isqrt64(long long v) —— 整数二分求 floor(sqrt(v))，v <= 1e14
.Lisqrt64:
    xorl    %eax, %eax              # lo
    movl    $10000000, %ecx         # hi
.Lis_loop:
    cmpq    %rcx, %rax
    jge     .Lis_done
    leaq    1(%rax,%rcx), %r8
    shrq    $1, %r8                 # mid
    movq    %r8, %r9
    imulq   %r9, %r9
    cmpq    %rdi, %r9
    jbe     .Lis_go
    leaq    -1(%r8), %rcx
    jmp     .Lis_loop
.Lis_go:
    movq    %r8, %rax
    jmp     .Lis_loop
.Lis_done:
    ret

    .section .note.GNU-stack,"",@progbits