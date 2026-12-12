# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1334. Find the City With the Smallest Number of Neighbors at a Threshold Distance
    # int findTheCity(int n, int** edges, int edgesSize, int* edgesColSize, int distanceThreshold)
    #
    # Floyd-Warshall 求全源最短路，然后统计每个城市在阈值内的可达城市数，
    # 取最小者；并列时取编号最大的城市。
    .equ INF, 1000000000
    .bss
    .balign 16
d34:
    .zero 10000 * 4
    .text
    .globl findTheCity
findTheCity:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movl %edi, %r12d  # n
    movq %rsi, %rbx  # edges
    movl %edx, %r13d  # edgesSize
    movl %r8d, %r14d  # threshold
    leaq d34(%rip), %r15
    movl %r12d, %eax
    imull %r12d, %eax
    movl %eax, 16(%rsp)  # n*n
    # 初始化
    xorl %ecx, %ecx
.LfindTheCityii:
    cmpl 16(%rsp), %ecx
    jge .LfindTheCityie
    movl $1000000000, (%r15,%rcx,4)
    incl %ecx
    jmp .LfindTheCityii
.LfindTheCityie:
    xorl %ecx, %ecx
.LfindTheCityid:
    cmpl %r12d, %ecx
    jge .LfindTheCityed
    movl %ecx, %eax
    imull %r12d, %eax
    addl %ecx, %eax
    movslq %eax, %rax
    movl $0, (%r15,%rax,4)
    incl %ecx
    jmp .LfindTheCityid
.LfindTheCityed:
    xorl %ecx, %ecx
.LfindTheCityel:
    cmpl %r13d, %ecx
    jge .LfindTheCityfl
    movq (%rbx,%rcx,8), %rax
    movl (%rax), %r8d  # u
    movl 4(%rax), %r9d  # v
    movl 8(%rax), %r10d  # w
    movl %r8d, %eax
    imull %r12d, %eax
    addl %r9d, %eax
    movslq %eax, %rax
    cmpl (%r15,%rax,4), %r10d
    jge .LfindTheCitye1
    movl %r10d, (%r15,%rax,4)
.LfindTheCitye1:
    movl %r9d, %eax
    imull %r12d, %eax
    addl %r8d, %eax
    movslq %eax, %rax
    cmpl (%r15,%rax,4), %r10d
    jge .LfindTheCityen
    movl %r10d, (%r15,%rax,4)
.LfindTheCityen:
    incl %ecx
    jmp .LfindTheCityel
.LfindTheCityfl:
    xorl %ecx, %ecx  # k
.LfindTheCityfk:
    cmpl %r12d, %ecx
    jge .LfindTheCityfd
    xorl %edx, %edx  # i
.LfindTheCityfi:
    cmpl %r12d, %edx
    jge .LfindTheCityfkn
    movl %edx, %eax
    imull %r12d, %eax
    addl %ecx, %eax
    movslq %eax, %rax
    movl (%r15,%rax,4), %r8d  # d[i][k]
    cmpl $1000000000, %r8d
    jge .LfindTheCityfin
    movl %ecx, %r9d
    imull %r12d, %r9d  # k*n
    movl %edx, %eax
    imull %r12d, %eax  # i*n
    movl %eax, (%rsp)
    xorl %esi, %esi  # j
.LfindTheCityfj:
    cmpl %r12d, %esi
    jge .LfindTheCityfin
    movl %r9d, %eax
    addl %esi, %eax
    movslq %eax, %rax
    movl (%r15,%rax,4), %r10d  # d[k][j]
    cmpl $1000000000, %r10d
    jge .LfindTheCityfjn
    addl %r8d, %r10d
    movl (%rsp), %eax
    addl %esi, %eax
    movslq %eax, %rax
    cmpl (%r15,%rax,4), %r10d
    jge .LfindTheCityfjn
    movl %r10d, (%r15,%rax,4)
.LfindTheCityfjn:
    incl %esi
    jmp .LfindTheCityfj
.LfindTheCityfin:
    incl %edx
    jmp .LfindTheCityfi
.LfindTheCityfkn:
    incl %ecx
    jmp .LfindTheCityfk
.LfindTheCityfd:
    movl $2147483632, %r8d  # 最少邻居数
    xorl %r9d, %r9d  # 答案城市
    xorl %edx, %edx  # i
.LfindTheCitycl:
    cmpl %r12d, %edx
    jge .LfindTheCitycd
    xorl %esi, %esi  # 计数
    movl %edx, %eax
    imull %r12d, %eax
    movl %eax, (%rsp)
    xorl %ecx, %ecx  # j
.LfindTheCitycj:
    cmpl %r12d, %ecx
    jge .LfindTheCitycjn
    cmpl %edx, %ecx
    je .LfindTheCitycjnn
    movl (%rsp), %eax
    addl %ecx, %eax
    movslq %eax, %rax
    movl (%r15,%rax,4), %eax
    cmpl %r14d, %eax
    jg .LfindTheCitycjnn
    incl %esi
.LfindTheCitycjnn:
    incl %ecx
    jmp .LfindTheCitycj
.LfindTheCitycjn:
    cmpl %r8d, %esi
    jg .LfindTheCitycln
    movl %esi, %r8d
    movl %edx, %r9d  # 小于等于都更新 => 并列取最大编号
.LfindTheCitycln:
    incl %edx
    jmp .LfindTheCitycl
.LfindTheCitycd:
    movl %r9d, %eax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

