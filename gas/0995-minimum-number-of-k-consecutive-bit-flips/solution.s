# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 995. Minimum Number of K Consecutive Bit Flips
    # int minKBitFlips(int* nums, int numsSize, int k)
    #
    # 从左到右贪心：当前位置的值 = 原值 xor 当前覆盖它的翻转次数奇偶。
    # 若为 0 就必须从这里开始翻一次，用差分数组记录翻转的结束位置。
    .bss
    .balign 4
flip:
    .zero 30002 * 4
    .text
    .globl minKBitFlips
minKBitFlips:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d
    leaq flip(%rip), %rdi
    xorl %eax, %eax
    movl %r12d, %ecx
    addl $2, %ecx
    rep stosl
    xorl %r14d, %r14d
    xorl %r15d, %r15d
    xorl %ebp, %ebp
.LminKBitFlipsloop:
    cmpl %r12d, %r14d
    jge .LminKBitFlipsdone
    movslq %r14d, %rax
    leaq flip(%rip), %rcx
    movl (%rcx,%rax,4), %edx
    xorl %edx, %r15d
    movl (%rbx,%rax,4), %edx
    xorl %r15d, %edx
    jnz .LminKBitFlipsnext
    movl %r14d, %eax
    addl %r13d, %eax
    cmpl %r12d, %eax
    jg .LminKBitFlipsbad
    incl %ebp
    xorl $1, %r15d
    movslq %eax, %rdx
    leaq flip(%rip), %rcx
    xorl $1, (%rcx,%rdx,4)
.LminKBitFlipsnext:
    incl %r14d
    jmp .LminKBitFlipsloop
.LminKBitFlipsdone:
    movl %ebp, %eax
    jmp .LminKBitFlipsout
.LminKBitFlipsbad:
    movl $-1, %eax
.LminKBitFlipsout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

