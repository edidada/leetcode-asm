# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1436. Destination City
    # char *destCity(char ***paths, int pathsSize, int *pathsColSize)
    # 终点城市就是只出现在每对的第二列、从未作为起点的城市。
    #
    # System V AMD64 ABI: rdi = paths, esi = pathsSize, rdx = pathsColSize
    .text
    .globl destCity
destCity:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # paths
    movl %esi, %r13d  # size
    xorl %ecx, %ecx  # 候选下标
.LdestCitycand:
    cmpl %r13d, %ecx
    jge .LdestCitynone
    movslq %ecx, %rax
    movq (%r12,%rax,8), %r14  # paths[i]
    movq 8(%r14), %r15  # 候选城市 = paths[i][1]
    xorl %edx, %edx  # j
.LdestCityscan:
    cmpl %r13d, %edx
    jge .LdestCityyes  # 所有起点都不等于它 → 终点
    movslq %edx, %rax
    movq (%r12,%rax,8), %rbx
    movq (%rbx), %rsi  # paths[j][0]
    xorl %r8d, %r8d
.LdestCitycmp:
    movzbl (%r15,%r8,1), %eax
    movzbl (%rsi,%r8,1), %r9d
    cmpl %r9d, %eax
    jne .LdestCitynextj
    testl %eax, %eax
    jz .LdestCitynextcand  # 完全相同 → 该候选是某条边的起点
    incl %r8d
    jmp .LdestCitycmp
.LdestCitynextj:
    incl %edx
    jmp .LdestCityscan
.LdestCitynextcand:
    incl %ecx
    jmp .LdestCitycand
.LdestCityyes:
    movq %r15, %rax
    jmp .LdestCityret
.LdestCitynone:
    xorl %eax, %eax
.LdestCityret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

