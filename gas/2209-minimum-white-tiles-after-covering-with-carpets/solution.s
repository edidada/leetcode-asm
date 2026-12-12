# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2209. Minimum White Tiles After Covering With Carpets
    # int minimumWhiteTiles(char* floor, int numCarpets, int carpetLen)
    #
    # dp[i][j]：前 i 块砖用 j 张地毯后仍可见的白砖数
    # dp[i][j] = min(dp[i-1][j] + floor[i-1]=='1', dp[max(0,i-L)][j-1])
    .bss
dp09:
    .zero 1004004 * 4
    .text
    .globl minimumWhiteTiles
minimumWhiteTiles:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %rbx  # floor
    movl %esi, %r12d  # numCarpets
    movl %edx, %r13d  # carpetLen
    xorl %eax, %eax
.LminimumWhiteTilessl:
    cmpb $0, (%rbx,%rax,1)
    je .LminimumWhiteTilessld
    incl %eax
    jmp .LminimumWhiteTilessl
.LminimumWhiteTilessld:
    movl %eax, %r14d  # n
    cmpl %r14d, %r12d
    jle .LminimumWhiteTilescap
    movl %r14d, %r12d
.LminimumWhiteTilescap:
    movl %r12d, %r15d
    incl %r15d  # C+1 = 列数
    leaq dp09(%rip), %rdi
    # dp[0][*] = 0
    xorl %ecx, %ecx
.LminimumWhiteTilesz0:
    cmpl %r15d, %ecx
    jge .LminimumWhiteTilesz0d
    movslq %ecx, %rax
    movl $0, (%rdi,%rax,4)
    incl %ecx
    jmp .LminimumWhiteTilesz0
.LminimumWhiteTilesz0d:
    movl $1, %ebp  # i
.LminimumWhiteTilesi:
    cmpl %r14d, %ebp
    jg .LminimumWhiteTilesidone
    movslq %ebp, %rax
    movzbl -1(%rbx,%rax,1), %r8d
    xorl $0, %r8d
    cmpl $49, %r8d
    sete %r8b
    movzbl %r8b, %r8d  # w
    # 上一行偏移
    movl %ebp, %eax
    decl %eax
    imull %r15d, %eax
    movslq %eax, %r9  # prev base
    movl %ebp, %eax
    imull %r15d, %eax
    movslq %eax, %r10  # cur base
    xorl %ecx, %ecx  # j
.LminimumWhiteTilesj:
    cmpl %r15d, %ecx
    jge .LminimumWhiteTilesjd
    # 不铺：dp[i-1][j] + w
    leaq (%r9,%rcx,1), %rax
    movslq %eax, %rax
    movl (%rdi,%rax,4), %r11d
    addl %r8d, %r11d
    testl %ecx, %ecx
    jz .LminimumWhiteTilesst
    # 铺：dp[max(0,i-L)][j-1]
    movl %ebp, %eax
    subl %r13d, %eax
    testl %eax, %eax
    jge .LminimumWhiteTilespos
    xorl %eax, %eax
.LminimumWhiteTilespos:
    imull %r15d, %eax
    addl %ecx, %eax
    decl %eax
    movslq %eax, %rax
    movl (%rdi,%rax,4), %edx
    cmpl %r11d, %edx
    jge .LminimumWhiteTilesst
    movl %edx, %r11d
.LminimumWhiteTilesst:
    leaq (%r10,%rcx,1), %rax
    movslq %eax, %rax
    movl %r11d, (%rdi,%rax,4)
    incl %ecx
    jmp .LminimumWhiteTilesj
.LminimumWhiteTilesjd:
    incl %ebp
    jmp .LminimumWhiteTilesi
.LminimumWhiteTilesidone:
    movl %r14d, %eax
    imull %r15d, %eax
    addl %r12d, %eax
    movslq %eax, %rax
    movl (%rdi,%rax,4), %eax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

