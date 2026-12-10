# LeetCode 189. Rotate Array
# void rotate(int *nums, int numsSize, int k)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, edx = k
# 三次反转：整体反转、前 k 反转、后 n-k 反转

    .text
    .globl  rotate
    .type   rotate, @function
rotate:
    testl   %esi, %esi
    jz      .Lrot_ret
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    %edx, %r13d
    movl    %r13d, %eax
    xorl    %edx, %edx
    divl    %r12d
    movl    %edx, %r13d             # k %= n
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r12d, %edx
    call    .Lrev_range
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lrev_range
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lrev_range
    popq    %r13
    popq    %r12
    popq    %rbx
.Lrot_ret:
    ret
    .size   rotate, .-rotate

# 反转 [esi, edx) 区间
.Lrev_range:
    movl    %edx, %ecx
    decl    %ecx                    # 末元素下标
    movl    %esi, %eax
.Lrev_loop:
    cmpl    %ecx, %eax
    jge     .Lrev_done
    movl    (%rdi,%rax,4), %r8d
    movl    (%rdi,%rcx,4), %r9d
    movl    %r9d, (%rdi,%rax,4)
    movl    %r8d, (%rdi,%rcx,4)
    incl    %eax
    decl    %ecx
    jmp     .Lrev_loop
.Lrev_done:
    ret

    .section .note.GNU-stack,"",@progbits