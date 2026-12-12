# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3780. Maximum Sum of Three Numbers Divisible by Three
    # int maxSumDivThree(int *nums, int numsSize)
    # 按余数维护每类最大的三个元素，再枚举 (0,0,0)/(1,1,1)/(2,2,2)/(0,1,2) 四种组合取最大和。
    #
    # System V AMD64 ABI
    .bss
    .balign 8
dv_top:
    .zero 9 * 4
    .text
    .globl maxSumDivThree
maxSumDivThree:
    pushq %rbx
    leaq dv_top(%rip), %r8
    xorl %ecx, %ecx
.LmaxSumDivThreezero:
    cmpl $9, %ecx
    jge .LmaxSumDivThreescan_setup
    movl $0, (%r8,%rcx,4)
    incl %ecx
    jmp .LmaxSumDivThreezero
.LmaxSumDivThreescan_setup:
    xorl %ecx, %ecx
.LmaxSumDivThreescan_loop:
    cmpl %esi, %ecx
    jge .LmaxSumDivThreecombos
    movl (%rdi,%rcx,4), %r9d
    movl %r9d, %eax
    xorl %edx, %edx
    movl $3, %r10d
    divl %r10d
    imull $12, %edx, %edx
    leaq (%r8,%rdx,1), %rbx
    xorl %r10d, %r10d
.LmaxSumDivThreefind:
    cmpl $3, %r10d
    jge .LmaxSumDivThreenext
    cmpl %r9d, (%rbx,%r10,4)
    jl .LmaxSumDivThreefound
    incl %r10d
    jmp .LmaxSumDivThreefind
.LmaxSumDivThreefound:
    movl $2, %r11d
.LmaxSumDivThreeshift:
    cmpl %r10d, %r11d
    jle .LmaxSumDivThreeput
    movl -4(%rbx,%r11,4), %eax
    movl %eax, (%rbx,%r11,4)
    decl %r11d
    jmp .LmaxSumDivThreeshift
.LmaxSumDivThreeput:
    movl %r9d, (%rbx,%r10,4)
.LmaxSumDivThreenext:
    incl %ecx
    jmp .LmaxSumDivThreescan_loop
.LmaxSumDivThreecombos:
    xorl %eax, %eax
    movl (%r8), %edx
    movl 4(%r8), %ecx
    movl 8(%r8), %r9d
    testl %edx, %edx
    jz .LmaxSumDivThreec1
    testl %ecx, %ecx
    jz .LmaxSumDivThreec1
    testl %r9d, %r9d
    jz .LmaxSumDivThreec1
    addl %ecx, %edx
    addl %r9d, %edx
    movl %edx, %eax
.LmaxSumDivThreec1:
    movl 12(%r8), %edx
    movl 16(%r8), %ecx
    movl 20(%r8), %r9d
    testl %edx, %edx
    jz .LmaxSumDivThreec2
    testl %ecx, %ecx
    jz .LmaxSumDivThreec2
    testl %r9d, %r9d
    jz .LmaxSumDivThreec2
    addl %ecx, %edx
    addl %r9d, %edx
    cmpl %eax, %edx
    jle .LmaxSumDivThreec2
    movl %edx, %eax
.LmaxSumDivThreec2:
    movl 24(%r8), %edx
    movl 28(%r8), %ecx
    movl 32(%r8), %r9d
    testl %edx, %edx
    jz .LmaxSumDivThreec3
    testl %ecx, %ecx
    jz .LmaxSumDivThreec3
    testl %r9d, %r9d
    jz .LmaxSumDivThreec3
    addl %ecx, %edx
    addl %r9d, %edx
    cmpl %eax, %edx
    jle .LmaxSumDivThreec3
    movl %edx, %eax
.LmaxSumDivThreec3:
    movl (%r8), %edx
    movl 12(%r8), %ecx
    movl 24(%r8), %r9d
    testl %edx, %edx
    jz .LmaxSumDivThreedone
    testl %ecx, %ecx
    jz .LmaxSumDivThreedone
    testl %r9d, %r9d
    jz .LmaxSumDivThreedone
    addl %ecx, %edx
    addl %r9d, %edx
    cmpl %eax, %edx
    jle .LmaxSumDivThreedone
    movl %edx, %eax
.LmaxSumDivThreedone:
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

