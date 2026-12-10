# LeetCode 202. Happy Number
# bool isHappy(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 al
# 数位平方和视作链表，快慢指针判环；环入口为 1 即快乐数

    .text
    .globl  isHappy
    .type   isHappy, @function
isHappy:
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp
    movl    %edi, %ebx              # slow
    movl    %edi, %r12d             # fast
.Lhn_loop:
    movl    %r12d, %edi
    call    .Ldigit_sq_sum
    movl    %eax, %r12d             # fast 走一步
    movl    %ebx, %edi
    call    .Ldigit_sq_sum
    movl    %eax, %ebx
    movl    %ebx, %edi
    call    .Ldigit_sq_sum
    movl    %eax, %ebx              # slow 走两步
    cmpl    %ebx, %r12d
    jne     .Lhn_loop
    cmpl    $1, %r12d
    sete    %al
    movzbl  %al, %eax
    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
    .size   isHappy, .-isHappy

# 数位平方和
.Ldigit_sq_sum:
    xorl    %r9d, %r9d
    movl    %edi, %eax
    movl    $10, %r8d
.Ldss_loop:
    testl   %eax, %eax
    jz      .Ldss_done
    xorl    %edx, %edx
    divl    %r8d
    movl    %edx, %ecx
    imull   %ecx, %ecx
    addl    %ecx, %r9d
    jmp     .Ldss_loop
.Ldss_done:
    movl    %r9d, %eax
    ret

    .section .note.GNU-stack,"",@progbits