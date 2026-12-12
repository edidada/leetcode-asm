# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3531. Count Covered Buildings
    # int countCoveredBuildings(int n, int **buildings, int buildingsSize,
    #                           int *buildingsColSize)
    # 建筑 (r, c) 被覆盖当且仅当同一行左右都有建筑，且同一列上下都有建筑。
    # 预处理每行的最小/最大列、每列的最小/最大行即可 O(1) 判断。
    #
    # System V AMD64 ABI:
    #   rdi = n, esi = buildings, edx = buildingsSize, ecx = buildingsColSize
    .bss
    .balign 4
cb_rowmin:
    .zero 100005 * 4
cb_rowmax:
    .zero 100005 * 4
cb_colmin:
    .zero 100005 * 4
cb_colmax:
    .zero 100005 * 4
    .text
    .globl countCoveredBuildings
countCoveredBuildings:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # n
    movq %rsi, %r13  # buildings
    movl %edx, %r14d  # buildingsSize
    leaq cb_rowmin(%rip), %rbx
    leaq cb_rowmax(%rip), %rbp
    leaq cb_colmin(%rip), %r15
    leaq cb_colmax(%rip), %r10
    xorl %ecx, %ecx
.LcountCoveredBuildingsinit:
    cmpl %r12d, %ecx
    jge .LcountCoveredBuildingsinit_done
    movl $2147483647, (%rbx,%rcx,4)
    movl $-1, (%rbp,%rcx,4)
    movl $2147483647, (%r15,%rcx,4)
    movl $-1, (%r10,%rcx,4)
    incl %ecx
    jmp .LcountCoveredBuildingsinit
.LcountCoveredBuildingsinit_done:
    xorl %ecx, %ecx
.LcountCoveredBuildingsscan:
    cmpl %r14d, %ecx
    jge .LcountCoveredBuildingscount
    movslq %ecx, %rax
    movq (%r13,%rax,8), %rsi
    movl (%rsi), %edx  # r
    movl 4(%rsi), %edi  # c
    movslq %edx, %rdx
    movslq %edi, %rdi
    movl (%rbx,%rdx,4), %eax
    cmpl %eax, %edi
    jge .LcountCoveredBuildingsrmin_ok
    movl %edi, (%rbx,%rdx,4)
.LcountCoveredBuildingsrmin_ok:
    movl (%rbp,%rdx,4), %eax
    cmpl %eax, %edi
    jle .LcountCoveredBuildingsrmax_ok
    movl %edi, (%rbp,%rdx,4)
.LcountCoveredBuildingsrmax_ok:
    movl (%r15,%rdi,4), %eax
    cmpl %eax, %edx
    jge .LcountCoveredBuildingscmin_ok
    movl %edx, (%r15,%rdi,4)
.LcountCoveredBuildingscmin_ok:
    movl (%r10,%rdi,4), %eax
    cmpl %eax, %edx
    jle .LcountCoveredBuildingscmax_ok
    movl %edx, (%r10,%rdi,4)
.LcountCoveredBuildingscmax_ok:
    incl %ecx
    jmp .LcountCoveredBuildingsscan
.LcountCoveredBuildingscount:
    xorl %r11d, %r11d
    xorl %ecx, %ecx
.LcountCoveredBuildingscl:
    cmpl %r14d, %ecx
    jge .LcountCoveredBuildingsdone
    movslq %ecx, %rax
    movq (%r13,%rax,8), %rsi
    movl (%rsi), %edx  # r
    movl 4(%rsi), %edi  # c
    movslq %edx, %rdx
    movslq %edi, %rdi
    movl (%rbx,%rdx,4), %eax
    cmpl %edi, %eax
    jge .LcountCoveredBuildingsnext
    movl (%rbp,%rdx,4), %eax
    cmpl %eax, %edi
    jge .LcountCoveredBuildingsnext
    movl (%r15,%rdi,4), %eax
    cmpl %edx, %eax
    jge .LcountCoveredBuildingsnext
    movl (%r10,%rdi,4), %eax
    cmpl %eax, %edx
    jge .LcountCoveredBuildingsnext
    incl %r11d
.LcountCoveredBuildingsnext:
    incl %ecx
    jmp .LcountCoveredBuildingscl
.LcountCoveredBuildingsdone:
    movl %r11d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

