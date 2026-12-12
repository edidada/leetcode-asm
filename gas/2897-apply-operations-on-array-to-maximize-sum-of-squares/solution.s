# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2897. Apply Operations on Array to Maximize Sum of Squares
    # int maxSum(int* nums, int numsSize, int k)
    #
    .bss
    .balign 4
cnt9c:
    .zero 32 * 4
    .text
    .globl maxSum
maxSum:
    pushq %rbx
    movl %edx, %r10d  # k
    leaq cnt9c(%rip), %r8
    xorl %ecx, %ecx
.LmaxSumz:
    cmpl $32, %ecx
    jge .LmaxSumzd
    movl $0, (%r8,%rcx,4)
    incl %ecx
    jmp .LmaxSumz
.LmaxSumzd:
    xorl %r9d, %r9d
.LmaxSumol:
    cmpl %esi, %r9d
    jge .LmaxSumold
    movslq %r9d, %rax
    movl (%rdi,%rax,4), %edx
    xorl %ecx, %ecx
.LmaxSumbl:
    cmpl $31, %ecx
    jge .LmaxSumbld
    btl %ecx, %edx
    jnc .LmaxSumbn
    incl (%r8,%rcx,4)
.LmaxSumbn:
    incl %ecx
    jmp .LmaxSumbl
.LmaxSumbld:
    incl %r9d
    jmp .LmaxSumol
.LmaxSumold:
    cmpl $31, %r10d
    jle .LmaxSumkok
    movl $31, %r10d
.LmaxSumkok:
    xorl %ebx, %ebx  # 答案
    xorl %r11d, %r11d  # i
.LmaxSumbi:
    cmpl %r10d, %r11d
    jge .LmaxSumbid
    xorl %edi, %edi  # 第 i 个元素
    xorl %ecx, %ecx
.LmaxSumbb:
    cmpl $31, %ecx
    jge .LmaxSumbbd
    cmpl %r11d, (%r8,%rcx,4)
    jle .LmaxSumbbn
    movl $1, %eax
    shll %cl, %eax
    orl %eax, %edi
.LmaxSumbbn:
    incl %ecx
    jmp .LmaxSumbb
.LmaxSumbbd:
    movl %edi, %eax
    imulq %rax, %rax
    movq $1000000007, %rcx
    xorl %edx, %edx
    divq %rcx
    addq %rdx, %rbx
    movq %rbx, %rax
    xorl %edx, %edx
    divq %rcx
    movq %rdx, %rbx
    incl %r11d
    jmp .LmaxSumbi
.LmaxSumbid:
    movq %rbx, %rax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

