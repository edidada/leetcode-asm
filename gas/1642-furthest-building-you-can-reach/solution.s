# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1642. Furthest Building You Can Reach
    # int furthestBuilding(int* heights, int heightsSize, int bricks, int ladders)
    #
    # 把所有正向高度差降序排序并做前缀和：走过前 m 段爬升时，
    # 梯子承担最大的 ladders 段，所以砖的消耗 = pre[m] - pre[min(ladders, m)]。
    .bss
df42:
    .zero 100005 * 4
pre42:
    .zero 100005 * 8
cnt42:
    .zero 1 * 4
    .text
    .globl furthestBuilding
furthestBuilding:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %rbx  # heights
    movl %esi, %r12d  # n
    movl %edx, %r13d  # bricks
    movl %ecx, %r14d  # ladders
    leaq df42(%rip), %r15
    # 收集正向差值
    xorl %r8d, %r8d  # 爬升段数
    movl $1, %ecx
.LfurthestBuildingcol:
    cmpl %r12d, %ecx
    jge .LfurthestBuildingcold
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    movl %ecx, %edx
    decl %edx
    movslq %edx, %rdx
    subl (%rbx,%rdx,4), %eax
    jle .LfurthestBuildingcn
    movslq %r8d, %rdx
    movl %eax, (%r15,%rdx,4)
    incl %r8d
.LfurthestBuildingcn:
    incl %ecx
    jmp .LfurthestBuildingcol
.LfurthestBuildingcold:
    movl %r8d, cnt42(%rip)
    # 大顶堆堆排（结果降序），sift42 会破坏 r8/r9/r10/r11
    movl %r8d, %ebp
    shrl $1, %ebp
    decl %ebp
.LfurthestBuildingheapify:
    testl %ebp, %ebp
    js .LfurthestBuildinghsort
    movl cnt42(%rip), %r8d  # sift42 会破坏 r8
    movl %ebp, %edi
    movl %r8d, %esi
    call sift42
    decl %ebp
    jmp .LfurthestBuildingheapify
.LfurthestBuildinghsort:
    movl cnt42(%rip), %r8d
    movl %r8d, %ebp
    decl %ebp
.LfurthestBuildingss:
    testl %ebp, %ebp
    jle .LfurthestBuildingssd
    movslq %ebp, %rax
    movl (%r15), %edx
    movl (%r15,%rax,4), %r11d
    movl %r11d, (%r15)
    movl %edx, (%r15,%rax,4)
    xorl %edi, %edi
    movl %ebp, %esi
    call sift42
    decl %ebp
    jmp .LfurthestBuildingss
.LfurthestBuildingssd:
    movl cnt42(%rip), %r8d
    # 前缀和
    leaq pre42(%rip), %r9
    movq $0, (%r9)
    xorl %ecx, %ecx
.LfurthestBuildingps:
    cmpl %r8d, %ecx
    jge .LfurthestBuildingpsd
    movslq %ecx, %rax
    movl (%r15,%rax,4), %eax
    cdqe 
    movslq %ecx, %rdx
    addq (%r9,%rdx,8), %rax
    incq %rdx
    movq %rax, (%r9,%rdx,8)
    incl %ecx
    jmp .LfurthestBuildingps
.LfurthestBuildingpsd:
    # 逐段结算
    xorl %r10d, %r10d  # 已遇到爬升段数 m
    movl $1, %ecx
.LfurthestBuildingwalk:
    cmpl %r12d, %ecx
    jge .LfurthestBuildingdone
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    movl %ecx, %edx
    decl %edx
    movslq %edx, %rdx
    subl (%rbx,%rdx,4), %eax
    jle .LfurthestBuildingwn
    incl %r10d
    # 砖消耗 = pre[m] - pre[min(ladders, m)]
    movl %r14d, %r11d
    cmpl %r10d, %r11d
    jle .LfurthestBuildingml
    movl %r10d, %r11d
.LfurthestBuildingml:
    movslq %r11d, %r11
    movslq %r10d, %rdx
    movq (%r9,%rdx,8), %rax
    subq (%r9,%r11,8), %rax
    movslq %r13d, %rdx
    cmpq %rdx, %rax
    jle .LfurthestBuildingwn
    movl %ecx, %eax
    decl %eax
    jmp .LfurthestBuildingret
.LfurthestBuildingwn:
    incl %ecx
    jmp .LfurthestBuildingwalk
.LfurthestBuildingdone:
    movl %r12d, %eax
    decl %eax
.LfurthestBuildingret:
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # edi = 起点，esi = 堆大小；对 df42 做下沉（大顶堆）
sift42:
    pushq %rbx
    pushq %r12
    leaq df42(%rip), %r8
    movl %edi, %ebx
.Lsift42lp:
    movl %ebx, %r10d
    addl %r10d, %r10d
    incl %r10d
    cmpl %esi, %r10d
    jge .Lsift42d
    movl %r10d, %r11d
    incl %r11d
    cmpl %esi, %r11d
    jge .Lsift42nc
    movslq %r10d, %rax
    movl (%r8,%rax,4), %eax
    movslq %r11d, %rdx
    cmpl (%r8,%rdx,4), %eax
    jge .Lsift42nc
    movl %r11d, %r10d
.Lsift42nc:
    movslq %ebx, %rax
    movl (%r8,%rax,4), %eax
    movslq %r10d, %rdx
    cmpl (%r8,%rdx,4), %eax
    jge .Lsift42d
    movslq %ebx, %rax
    movl (%r8,%rax,4), %r12d
    movslq %r10d, %rdx
    movl (%r8,%rdx,4), %edx
    movl %edx, (%r8,%rax,4)
    movslq %r10d, %rdx
    movl %r12d, (%r8,%rdx,4)
    movl %r10d, %ebx
    jmp .Lsift42lp
.Lsift42d:
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

