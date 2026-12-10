# LeetCode 2028. Find Missing Observations
# int *missingRolls(int *rolls, int rollsSize, int mean, int n, int *returnSize)
# 先算出剩余点数和，再尽量均匀地分配到 n 次投掷中。
#
# System V AMD64 ABI:
#   rdi = rolls, esi = rollsSize, edx = mean, ecx = n, r8 = returnSize

    .text
    .globl  missingRolls
    .type   missingRolls, @function
missingRolls:
    movq    %r8, %r9                # returnSize
    movl    %edx, %r10d             # mean
    movl    %ecx, %r11d             # n
    testl   %r11d, %r11d
    jz      .Lmr_empty

    xorl    %eax, %eax              # sum of known rolls
    xorl    %ecx, %ecx
.Lmr_sum_loop:
    cmpl    %esi, %ecx
    jge     .Lmr_sum_done
    movslq  (%rdi,%rcx,4), %rdx
    addq    %rdx, %rax
    incl    %ecx
    jmp     .Lmr_sum_loop
.Lmr_sum_done:
    movl    %esi, %edx
    addl    %r11d, %edx             # rollsSize + n
    movslq  %edx, %rdx
    imulq   %r10, %rdx              # total sum
    subq    %rax, %rdx              # remaining sum
    movslq  %r11d, %rax
    cmpq    %rax, %rdx
    jl      .Lmr_empty
    movq    %rax, %rcx
    imulq   $6, %rcx, %rcx
    cmpq    %rcx, %rdx
    jg      .Lmr_empty

    movq    %rdx, %rax
    xorl    %edx, %edx
    movl    %r11d, %ecx
    divq    %rcx                    # rax = base, rdx = extra
    leaq    missing_result(%rip), %rdi
    xorl    %ecx, %ecx
.Lmr_fill_loop:
    cmpl    %r11d, %ecx
    jge     .Lmr_filled
    movq    %rax, %r8
    cmpl    %edx, %ecx
    jge     .Lmr_store
    incq    %r8
.Lmr_store:
    movl    %r8d, (%rdi,%rcx,4)
    incl    %ecx
    jmp     .Lmr_fill_loop
.Lmr_filled:
    movl    %r11d, (%r9)
    movq    %rdi, %rax
    ret

.Lmr_empty:
    movl    $0, (%r9)
    leaq    missing_result(%rip), %rax
    ret
    .size   missingRolls, .-missingRolls

    .bss
    .align  4
missing_result:
    .zero   400000

    .section .note.GNU-stack,"",@progbits