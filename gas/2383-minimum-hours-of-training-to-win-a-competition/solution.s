# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2383. Minimum Hours of Training to Win a Competition
    # int minNumberOfHours(int initialEnergy, int initialExperience,
    #                      int* energy, int energySize,
    #                      int* experience, int experienceSize)
    #
    # 能量只会被消耗：必须一开始就严格大于所有对手能量之和。
    # 经验只会增长：按顺序贪心补差即可。
    .text
    .globl minNumberOfHours
minNumberOfHours:
    xorl %eax, %eax  # sumE
    xorl %r10d, %r10d
.LminNumberOfHourse:
    cmpl %ecx, %r10d
    jge .LminNumberOfHoursed
    movslq %r10d, %r11
    addl (%rdx,%r11,4), %eax
    incl %r10d
    jmp .LminNumberOfHourse
.LminNumberOfHoursed:
    subl %edi, %eax
    incl %eax
    xorl %r11d, %r11d  # ans
    testl %eax, %eax
    jle .LminNumberOfHoursx
    movl %eax, %r11d
.LminNumberOfHoursx:
    movl %esi, %eax  # cur = initialExperience
    xorl %r10d, %r10d
.LminNumberOfHoursxl:
    cmpl %r9d, %r10d
    jge .LminNumberOfHoursxd
    movslq %r10d, %rcx
    movl (%r8,%rcx,4), %edx  # v
    cmpl %edx, %eax
    jg .LminNumberOfHourssk
    movl %edx, %ecx
    subl %eax, %ecx
    incl %ecx
    addl %ecx, %r11d  # ans += v - cur + 1
    leal 1(%rdx), %eax
.LminNumberOfHourssk:
    addl %edx, %eax
    incl %r10d
    jmp .LminNumberOfHoursxl
.LminNumberOfHoursxd:
    movl %r11d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

