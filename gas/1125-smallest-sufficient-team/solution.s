# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1125. Smallest Sufficient Team
    # int* smallestSufficientTeam(char** req_skills, int rs, char*** people, int ps,
    #                             int* peopleColSize, int* returnSize)
    #
    # 技能数 <= 16，把每个人的技能压成位掩码，做「覆盖状态」DP：
    # dp[mask] = 覆盖 mask 所需最少人数，prev/who 记录转移，最后回溯出人员列表。
    .bss
    .balign 8
st_mask:
    .zero 64 * 4
st_dp:
    .zero 65540 * 4
st_prev:
    .zero 65540 * 4
st_who:
    .zero 65540 * 4
st_out:
    .zero 64 * 4
    .text
    # rdi, rsi -> eax = 1 若字符串相同（只破坏 rax, rcx, rdx）
st_same:
    xorl %ecx, %ecx
.Lst_samel:
    movb (%rdi,%rcx,1), %al
    movb (%rsi,%rcx,1), %dl
    cmpb %dl, %al
    jne .Lst_sameno
    testb %al, %al
    je .Lst_sameyes
    incl %ecx
    jmp .Lst_samel
.Lst_sameyes:
    movl $1, %eax
    ret
.Lst_sameno:
    xorl %eax, %eax
    ret
    .globl smallestSufficientTeam
smallestSufficientTeam:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx  # req_skills
    movl %esi, %r12d  # rs
    movq %rdx, %r13  # people
    movl %ecx, %r14d  # ps
    movq %r8, %r15  # peopleColSize
    movq %r9, (%rsp)  # returnSize
    # 每个人技能掩码
    xorl %ebp, %ebp
.LsmallestSufficientTeamp1:
    cmpl %r14d, %ebp
    jge .LsmallestSufficientTeamp1d
    movslq %ebp, %rax
    movq (%r13,%rax,8), %rax  # people[p]
    movq %rax, 16(%rsp)
    movslq %ebp, %rax
    movl (%r15,%rax,4), %eax  # 该人技能数
    movl %eax, 24(%rsp)
    xorl %r10d, %r10d  # mask
    movl $0, 32(%rsp)  # k
.LsmallestSufficientTeamk1:
    movl 32(%rsp), %eax
    cmpl 24(%rsp), %eax
    jge .LsmallestSufficientTeamk1d
    movq 16(%rsp), %rcx
    movslq %eax, %rdx
    movq (%rcx,%rdx,8), %rdi  # 技能名
    xorl %r11d, %r11d  # j
.LsmallestSufficientTeamj1:
    cmpl %r12d, %r11d
    jge .LsmallestSufficientTeamjn
    movslq %r11d, %rax
    movq (%rbx,%rax,8), %rsi
    call st_same
    testl %eax, %eax
    jnz .LsmallestSufficientTeamhit
    incl %r11d
    jmp .LsmallestSufficientTeamj1
.LsmallestSufficientTeamhit:
    movl %r11d, %ecx
    movl $1, %edx
    shll %cl, %edx
    orl %edx, %r10d
.LsmallestSufficientTeamjn:
    incl 32(%rsp)
    jmp .LsmallestSufficientTeamk1
.LsmallestSufficientTeamk1d:
    leaq st_mask(%rip), %rcx
    movslq %ebp, %rax
    movl %r10d, (%rcx,%rax,4)
    incl %ebp
    jmp .LsmallestSufficientTeamp1
.LsmallestSufficientTeamp1d:
    # dp 初始化
    movl $1, %eax
    movl %r12d, %ecx
    shll %cl, %eax  # total = 1 << rs
    movl %eax, 8(%rsp)
    leaq st_dp(%rip), %rdi
    movl %eax, %ecx
    movl $1061109567, %eax
    rep stosl
    movl $0, st_dp(%rip)
    # DP：dp[nm] = min(dp[nm], dp[mask] + 1)
    xorl %ebp, %ebp
.LsmallestSufficientTeamm1:
    cmpl 8(%rsp), %ebp
    jge .LsmallestSufficientTeamm1d
    leaq st_dp(%rip), %rcx
    movl (%rcx,%rbp,4), %eax
    cmpl $1061109567, %eax
    je .LsmallestSufficientTeamm1n
    xorl %r11d, %r11d
.LsmallestSufficientTeamm2:
    cmpl %r14d, %r11d
    jge .LsmallestSufficientTeamm2d
    leaq st_mask(%rip), %rcx
    movslq %r11d, %rdx
    movl (%rcx,%rdx,4), %edx
    orl %ebp, %edx  # nm
    cmpl %ebp, %edx
    je .LsmallestSufficientTeamm2n
    leaq st_dp(%rip), %rcx
    movslq %edx, %rsi
    movl (%rcx,%rsi,4), %r8d
    movl %eax, %r9d
    incl %r9d
    cmpl %r9d, %r8d
    jle .LsmallestSufficientTeamm2n
    movl %r9d, (%rcx,%rsi,4)
    leaq st_prev(%rip), %rcx
    movl %ebp, (%rcx,%rsi,4)
    leaq st_who(%rip), %rcx
    movl %r11d, (%rcx,%rsi,4)
.LsmallestSufficientTeamm2n:
    incl %r11d
    jmp .LsmallestSufficientTeamm2
.LsmallestSufficientTeamm2d:
.LsmallestSufficientTeamm1n:
    incl %ebp
    jmp .LsmallestSufficientTeamm1
.LsmallestSufficientTeamm1d:
    # 回溯
    movl 8(%rsp), %ebp
    decl %ebp
    xorl %r12d, %r12d  # 结果人数
.LsmallestSufficientTeambt:
    testl %ebp, %ebp
    jz .LsmallestSufficientTeambtd
    leaq st_who(%rip), %rcx
    movl (%rcx,%rbp,4), %eax
    leaq st_out(%rip), %rcx
    movslq %r12d, %rdx
    movl %eax, (%rcx,%rdx,4)
    incl %r12d
    leaq st_prev(%rip), %rcx
    movl (%rcx,%rbp,4), %ebp
    jmp .LsmallestSufficientTeambt
.LsmallestSufficientTeambtd:
    movl %r12d, %edi
    shll $2, %edi
    call malloc@PLT
    movq %rax, %rbx
    xorl %ecx, %ecx
.LsmallestSufficientTeamo1:
    cmpl %r12d, %ecx
    jge .LsmallestSufficientTeamo1d
    leaq st_out(%rip), %rsi
    movslq %ecx, %rdx
    movl (%rsi,%rdx,4), %edx
    movslq %ecx, %rsi
    movl %edx, (%rbx,%rsi,4)
    incl %ecx
    jmp .LsmallestSufficientTeamo1
.LsmallestSufficientTeamo1d:
    movq (%rsp), %rcx
    movl %r12d, (%rcx)
    movq %rbx, %rax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

