# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3494. Find the Minimum Amount of Time to Brew Potions
    # long long minTime(int *skill, int skillSize, int *mana, int manaSize)
    # 药水必须连续经过所有巫师，中间不能等待。设第 j 个药水的开始时间为 S_j，
    # 则 S_j = max_i (S_{j-1} + prefix[i+1]*mana[j-1] - prefix[i]*mana[j])。
    # 答案为 S_{m-1} + sum(skill)*mana[m-1]。
    #
    # System V AMD64 ABI:
    #   rdi = skill, esi = skillSize, rdx = mana, ecx = manaSize
    .bss
    .balign 8
bp_prefix:
    .zero 5005 * 8
    .text
    .globl minTime
minTime:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # skill
    movl %esi, %r13d  # n
    movq %rdx, %r14  # mana
    movl %ecx, %r15d  # m
    testl %r15d, %r15d
    jle .LminTimezero
    leaq bp_prefix(%rip), %rbx
    movq $0, (%rbx)
    xorl %r9d, %r9d  # i
    xorl %r11d, %r11d  # 技能前缀和
.LminTimeprefix:
    cmpl %r13d, %r9d
    jge .LminTimeprefix_done
    movslq %r9d, %rax
    movl (%r12,%rax,4), %ecx
    addl %ecx, %r11d
    movq %r11, 8(%rbx,%rax,8)
    incl %r9d
    jmp .LminTimeprefix
.LminTimeprefix_done:
    xorl %ebp, %ebp  # S = 0
    movl $1, %r8d  # j = 1
.LminTimemana_loop:
    cmpl %r15d, %r8d
    jge .LminTimedone
    movq $9223372036854775808, %r10  # best = INT64_MIN
    xorl %r9d, %r9d  # i = 0
.LminTimeinner:
    cmpl %r13d, %r9d
    jge .LminTimeinner_done
    movslq %r9d, %rax
    movq 8(%rbx,%rax,8), %rcx  # prefix[i+1]
    movslq %r8d, %rsi
    movl -4(%r14,%rsi,4), %edx  # mana[j-1]
    imulq %rdx, %rcx
    addq %rbp, %rcx  # S + prefix[i+1]*mana[j-1]
    movq (%rbx,%rax,8), %r11  # prefix[i]
    movl (%r14,%rsi,4), %edx  # mana[j]
    imulq %rdx, %r11
    subq %r11, %rcx  # cand
    cmpq %r10, %rcx
    jle .LminTimenext_i
    movq %rcx, %r10
.LminTimenext_i:
    incl %r9d
    jmp .LminTimeinner
.LminTimeinner_done:
    movq %r10, %rbp  # S = best
    incl %r8d
    jmp .LminTimemana_loop
.LminTimedone:
    movslq %r13d, %rax
    movq (%rbx,%rax,8), %rax  # sumSkill
    movslq %r15d, %rcx
    movl -4(%r14,%rcx,4), %edx
    imulq %rdx, %rax
    addq %rbp, %rax
    jmp .LminTimeret
.LminTimezero:
    xorl %eax, %eax
.LminTimeret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

