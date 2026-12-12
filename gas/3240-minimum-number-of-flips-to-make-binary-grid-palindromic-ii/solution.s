# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3240. Minimum Number of Flips to Make Binary Grid Palindromic II
    # int minFlips(int **grid, int gridSize, int *gridColSize)
    # 要求所有行、所有列都回文，并且网格中 1 的总数能被 4 整除。
    #   1. 四角对称组的 4 个格子：代价 min(c, 4-c)；
    #   2. 若 m,n 都为奇数，正中心单格必须为 0，代价 grid[m/2][n/2]；
    #   3. 中间行、中间列上的成对格子：若两格相同则累加 1 的个数，
    #      否则计入一个“不匹配对”，每个需要 1 次翻转；
    #   4. 若没有不匹配对且已匹配部分 1 的个数模 4 余 2，需要额外翻 2 个 1。
    #
    # System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize
    .text
    .globl minFlips
minFlips:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # grid
    movl %esi, %r13d  # m
    movl (%rdx), %r14d  # n
    xorl %r15d, %r15d  # answer
    xorl %r10d, %r10d  # 中间行/列已匹配对的 1 个数
    xorl %r11d, %r11d  # 不匹配对数
    # ---- 4 个格子的对称组 ----
    xorl %ebx, %ebx  # i
.LminFlipsquad_i:
    movl %r13d, %eax
    shrl $1, %eax  # m / 2
    cmpl %eax, %ebx
    jge .LminFlipsquad_done
    xorl %ebp, %ebp  # j
.LminFlipsquad_j:
    movl %r14d, %eax
    shrl $1, %eax  # n / 2
    cmpl %eax, %ebp
    jge .LminFlipsquad_next
    movl %r13d, %r8d
    decl %r8d
    subl %ebx, %r8d  # x = m - 1 - i
    movl %r14d, %r9d
    decl %r9d
    subl %ebp, %r9d  # y = n - 1 - j
    movq (%r12,%rbx,8), %rax
    movq (%r12,%r8,8), %rsi
    movl (%rax,%rbp,4), %edi
    addl (%rax,%r9,4), %edi
    addl (%rsi,%rbp,4), %edi
    addl (%rsi,%r9,4), %edi  # c = 1 的个数
    cmpl $2, %edi
    jle .LminFlipsquad_add
    movl $4, %eax
    subl %edi, %eax
    movl %eax, %edi
.LminFlipsquad_add:
    addl %edi, %r15d
    incl %ebp
    jmp .LminFlipsquad_j
.LminFlipsquad_next:
    incl %ebx
    jmp .LminFlipsquad_i
.LminFlipsquad_done:
    # ---- 正中心单格 ----
    testl $1, %r13d
    jz .LminFlipsno_center
    testl $1, %r14d
    jz .LminFlipsno_center
    movl %r13d, %eax
    shrl $1, %eax
    movl %r14d, %ecx
    shrl $1, %ecx
    movq (%r12,%rax,8), %rdx
    movl (%rdx,%rcx,4), %edx
    addl %edx, %r15d
.LminFlipsno_center:
    # ---- 中间行（m 为奇数） ----
    testl $1, %r13d
    jz .LminFlipsno_mid_row
    movl %r13d, %eax
    shrl $1, %eax
    movq (%r12,%rax,8), %rdi  # 中间行
    xorl %ebp, %ebp
.LminFlipsmr_j:
    movl %r14d, %ecx
    shrl $1, %ecx  # n / 2
    cmpl %ecx, %ebp
    jge .LminFlipsmid_row_done
    movl %r14d, %edx
    decl %edx
    subl %ebp, %edx  # n - 1 - j
    movl (%rdi,%rbp,4), %eax
    movl (%rdi,%rdx,4), %r8d
    cmpl %r8d, %eax
    jne .LminFlipsmr_diff
    addl %eax, %eax
    addl %eax, %r10d
    jmp .LminFlipsmr_next
.LminFlipsmr_diff:
    incl %r11d
.LminFlipsmr_next:
    incl %ebp
    jmp .LminFlipsmr_j
.LminFlipsmid_row_done:
.LminFlipsno_mid_row:
    # ---- 中间列（n 为奇数） ----
    testl $1, %r14d
    jz .LminFlipsno_mid_col
    movl %r14d, %edx
    shrl $1, %edx  # 中间列
    xorl %ebx, %ebx
.LminFlipsmc_i:
    movl %r13d, %ecx
    shrl $1, %ecx  # m / 2
    cmpl %ecx, %ebx
    jge .LminFlipsmid_col_done
    movl %r13d, %r8d
    decl %r8d
    subl %ebx, %r8d  # x = m - 1 - i
    movq (%r12,%rbx,8), %rdi
    movq (%r12,%r8,8), %rsi
    movl (%rdi,%rdx,4), %eax
    movl (%rsi,%rdx,4), %r8d
    cmpl %r8d, %eax
    jne .LminFlipsmc_diff
    addl %eax, %eax
    addl %eax, %r10d
    jmp .LminFlipsmc_next
.LminFlipsmc_diff:
    incl %r11d
.LminFlipsmc_next:
    incl %ebx
    jmp .LminFlipsmc_i
.LminFlipsmid_col_done:
.LminFlipsno_mid_col:
    # ---- 总数必须能被 4 整除 ----
    movl %r10d, %eax
    andl $3, %eax
    testl %eax, %eax
    jz .LminFlipsadd_diff
    testl %r11d, %r11d
    jz .LminFlipsadd_two
.LminFlipsadd_diff:
    addl %r11d, %r15d
    jmp .LminFlipsdone
.LminFlipsadd_two:
    addl $2, %r15d
.LminFlipsdone:
    movl %r15d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

