# LeetCode 2601. Prime Subtraction Operation
# bool primeSubOperation(int *nums, int numsSize)
# 从右往左贪心。为了让前一个数更容易处理，当前位置的结果应尽可能大，
# 但仍小于后一个数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  primeSubOperation
    .type   primeSubOperation, @function
primeSubOperation:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    leaq    ps_sieve(%rip), %rbx

    # 埃氏筛生成 0..1000 的素数表
    movq    %rbx, %rdi
    movb    $1, %al
    movl    $1001, %ecx
    cld
    rep stosb
    movb    $0, (%rbx)
    movb    $0, 1(%rbx)
    movl    $2, %ecx
.Lps_sieve_outer:
    cmpl    $1001, %ecx
    jge     .Lps_sieve_done
    cmpb    $0, (%rbx,%rcx)
    je      .Lps_sieve_next
    movl    %ecx, %edx
    imull   %ecx, %edx
    cmpl    $1000, %edx
    jg      .Lps_sieve_next
.Lps_mark:
    movb    $0, (%rbx,%rdx)
    addl    %ecx, %edx
    cmpl    $1000, %edx
    jle     .Lps_mark
.Lps_sieve_next:
    incl    %ecx
    jmp     .Lps_sieve_outer
.Lps_sieve_done:
    cmpl    $1, %r13d
    jle     .Lps_good

    movl    %r13d, %r15d
    decl    %r15d                   # i = n - 2
    movl    -4(%r12,%r13,4), %r14d  # next = nums[n-1]

.Lps_loop:
    cmpl    $0, %r15d
    jl      .Lps_good
    movl    (%r12,%r15,4), %eax     # current
    cmpl    %r14d, %eax
    jl      .Lps_no_op

    # 需要找最小素数 p，使 current - p < next
    movl    %eax, %edx
    subl    %r14d, %edx             # current - next >= 0
    incl    %edx                    # p 从 diff+1 开始
.Lps_find_prime:
    cmpl    %eax, %edx
    jge     .Lps_bad                # p 必须严格小于 current
    cmpb    $0, (%rbx,%rdx)
    jne     .Lps_found
    incl    %edx
    jmp     .Lps_find_prime
.Lps_found:
    subl    %edx, %eax
.Lps_no_op:
    movl    %eax, %r14d
    decl    %r15d
    jmp     .Lps_loop

.Lps_good:
    movl    $1, %eax
    jmp     .Lps_done
.Lps_bad:
    xorl    %eax, %eax
.Lps_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   primeSubOperation, .-primeSubOperation

    .bss
    .align  1
ps_sieve:
    .zero   1001

    .section .note.GNU-stack,"",@progbits