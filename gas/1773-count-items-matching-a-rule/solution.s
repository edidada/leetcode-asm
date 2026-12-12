# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1773. Count Items Matching a Rule
    # int countMatches(char ***items, int itemsSize, int *itemsColSize, char *ruleKey, char *ruleValue)
    # 先按 ruleKey 定位列（type=0, color=1, name=2），再统计该列与 ruleValue 相同的条目数。
    #
    # System V AMD64 ABI: rdi = items, esi = n, rdx = colSize, rcx = ruleKey, r8 = ruleValue
    .section .rodata
k_type:
    .ascii "type"
    .byte 0
k_color:
    .ascii "color"
    .byte 0
    .text
    .globl countMatches
countMatches:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # items
    movl %esi, %r13d  # n
    movq %r8, %r15  # ruleValue
    # 判定列下标
    movq %rcx, %rsi  # ruleKey
    movl $2, %r14d  # 默认 name
    xorl %ecx, %ecx
    leaq k_type(%rip), %rbx
.LcountMatchescmp_type:
    movzbl (%rsi,%rcx,1), %eax
    movzbl (%rbx,%rcx,1), %edx
    cmpl %edx, %eax
    jne .LcountMatchestry_color
    testl %eax, %eax
    jz .LcountMatchesis_type
    incl %ecx
    jmp .LcountMatchescmp_type
.LcountMatchesis_type:
    xorl %r14d, %r14d
    jmp .LcountMatchesscaninit
.LcountMatchestry_color:
    leaq k_color(%rip), %rbx
    xorl %ecx, %ecx
.LcountMatchescmp_color:
    movzbl (%rsi,%rcx,1), %eax
    movzbl (%rbx,%rcx,1), %edx
    cmpl %edx, %eax
    jne .LcountMatchesscaninit
    testl %eax, %eax
    jz .LcountMatchesis_color
    incl %ecx
    jmp .LcountMatchescmp_color
.LcountMatchesis_color:
    movl $1, %r14d
.LcountMatchesscaninit:
    xorl %r8d, %r8d  # 命中数
    xorl %ecx, %ecx
.LcountMatchesscan:
    cmpl %r13d, %ecx
    jge .LcountMatchesdone
    movslq %ecx, %rax
    movq (%r12,%rax,8), %rbx  # items[i]
    movslq %r14d, %rax
    movq (%rbx,%rax,8), %rsi  # 目标列字符串
    xorl %edx, %edx
.LcountMatchescmpv:
    movzbl (%rsi,%rdx,1), %eax
    movzbl (%r15,%rdx,1), %r9d
    cmpl %r9d, %eax
    jne .LcountMatchesnextitem
    testl %eax, %eax
    jz .LcountMatchesmatch
    incl %edx
    jmp .LcountMatchescmpv
.LcountMatchesmatch:
    incl %r8d
.LcountMatchesnextitem:
    incl %ecx
    jmp .LcountMatchesscan
.LcountMatchesdone:
    movl %r8d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

