# LeetCode 2614. Prime In Diagonal
# int diagonalPrime(int **nums, int numsSize, int *numsColSize)
# 扫描主对角线和副对角线上的所有元素，用试除法判断素数，记录最大素数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = numsColSize

    .text
# 本地辅助函数：edi = 待判断的数，返回 eax = 1（素数）/ 0（非素数）
.Lis_prime:
    cmpl    $2, %edi
    jl      .Lip_no
    movl    $2, %ecx
.Lip_loop:
    movl    %ecx, %eax
    imull   %ecx, %eax
    cmpl    %edi, %eax
    jg      .Lip_yes
    movl    %edi, %eax
    xorl    %edx, %edx
    divl    %ecx
    testl   %edx, %edx
    jz      .Lip_no
    incl    %ecx
    jmp     .Lip_loop
.Lip_yes:
    movl    $1, %eax
    ret
.Lip_no:
    xorl    %eax, %eax
    ret

    .globl  diagonalPrime
    .type   diagonalPrime, @function
diagonalPrime:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    movq    %rdi, %r11              # 矩阵
    movl    %esi, %r12d             # n
    xorl    %ebx, %ebx              # 最大素数
    xorl    %r8d, %r8d              # 行下标

.Ldp_loop:
    cmpl    %r12d, %r8d
    jge     .Ldp_done
    movq    (%r11,%r8,8), %r9

    movl    (%r9,%r8,4), %r10d      # 主对角线元素
    movl    %r10d, %edi
    call    .Lis_prime
    testl   %eax, %eax
    jz      .Ldp_second
    cmpl    %ebx, %r10d
    jle     .Ldp_second
    movl    %r10d, %ebx

.Ldp_second:
    leal    -1(%r12), %eax
    subl    %r8d, %eax              # 副对角线列号 n - 1 - i
    movq    (%r11,%r8,8), %r9
    movl    (%r9,%rax,4), %r10d
    movl    %r10d, %edi
    call    .Lis_prime
    testl   %eax, %eax
    jz      .Ldp_next
    cmpl    %ebx, %r10d
    jle     .Ldp_next
    movl    %r10d, %ebx

.Ldp_next:
    incl    %r8d
    jmp     .Ldp_loop

.Ldp_done:
    movl    %ebx, %eax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   diagonalPrime, .-diagonalPrime

    .section .note.GNU-stack,"",@progbits