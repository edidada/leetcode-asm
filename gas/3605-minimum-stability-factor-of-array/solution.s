# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3605. Minimum Stability Factor of Array
    # int minStable(int *nums, int numsSize, int maxC)
    # 稳定性因子 = 最长稳定子数组（gcd >= 2）的长度。
    # 可以修改至多 maxC 个元素（改成 1 即可破坏所有包含它的子数组）。
    #
    # 二分答案 d（允许的最长稳定长度）。判断“能否让长度 >= d+1 的稳定子数组消失”：
    # 对每个长度为 d+1 且 gcd >= 2 的窗口，若还没有被修改点覆盖，就在窗口右端点修改。
    # 这是区间选点的经典贪心，一定最优。
    #
    # 窗口 gcd 用 gcd 稀疏表 O(1) 查询。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = maxC
    .bss
    .balign 8
st:
    .zero 1800090 * 4
    .text
    # 判断长度 L 的窗口能否全部被 <= maxC 次修改破坏；edi = L
    # 返回 eax = 1/0
check_len:
    movl %edi, %ecx
    decl %ecx  # r = L - 1
    xorl %ebx, %ebx  # 修改次数
    movl $-1, %r9d  # 最近一次修改位置
.Lcheck_lenloop:
    cmpl %r12d, %ecx
    jge .Lcheck_lenok
    # l = r - L + 1
    movl %ecx, %r10d
    subl %edi, %r10d
    incl %r10d
    # j = floor(log2(L)), p2 = 2^j
    movl %edi, %r8d
    bsrl %r8d, %r8d
    movl %ecx, %edx
    movl %r8d, %ecx
    movl $1, %r14d
    shll %cl, %r14d
    movl %edx, %ecx
    # 第 j 行指针
    movl %r8d, %eax
    imull %r12d, %eax
    movslq %eax, %rax
    leaq (%r13,%rax,4), %r11
    movl (%r11,%r10,4), %esi
    movl %r10d, %eax
    addl %edi, %eax
    subl %r14d, %eax
    movl (%r11,%rax,4), %edx
    # gcd(esi, edx)
    movl %esi, %eax
.Lcheck_lengcd:
    testl %edx, %edx
    jz .Lcheck_lengcd_done
    movl %edx, %esi
    xorl %edx, %edx
    divl %esi
    movl %esi, %eax
    jmp .Lcheck_lengcd
.Lcheck_lengcd_done:
    cmpl $2, %eax
    jl .Lcheck_lenskip
    cmpl %r10d, %r9d
    jge .Lcheck_lenskip  # 该窗口已被覆盖
    incl %ebx
    movl %ecx, %r9d
    cmpl %r15d, %ebx
    jg .Lcheck_lenfail
.Lcheck_lenskip:
    incl %ecx
    jmp .Lcheck_lenloop
.Lcheck_lenok:
    movl $1, %eax
    ret
.Lcheck_lenfail:
    xorl %eax, %eax
    ret
    .globl minStable
minStable:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movq %rdi, %rbx  # nums
    movl %esi, %r12d  # n
    movl %edx, %r15d  # maxC
    leaq st(%rip), %r13  # 稀疏表
    # 第 0 行
    xorl %ecx, %ecx
.LminStablerow0:
    cmpl %r12d, %ecx
    jge .LminStablerow0_done
    movl (%rbx,%rcx,4), %eax
    movl %eax, (%r13,%rcx,4)
    incl %ecx
    jmp .LminStablerow0
.LminStablerow0_done:
    # 构建 gcd 稀疏表
    movl $1, (%rsp)  # half = 2^(j-1)
    movl $1, %r14d  # j
.LminStablerow_j:
    movl (%rsp), %esi
    addl %esi, %esi  # span
    cmpl %r12d, %esi
    jg .LminStablebuilt
    movl %r14d, %eax
    decl %eax
    imull %r12d, %eax
    movslq %eax, %r8
    shlq $2, %r8  # 上一行字节偏移
    movl %r14d, %eax
    imull %r12d, %eax
    movslq %eax, %r9
    shlq $2, %r9  # 当前行字节偏移
    leaq (%r13,%r8,1), %r10
    leaq (%r13,%r9,1), %r11
    movl %r12d, %edi
    subl %esi, %edi  # limit = n - span
    xorl %ecx, %ecx
.LminStablecol_j:
    cmpl %edi, %ecx
    jg .LminStablenext_row
    movl (%r10,%rcx,4), %eax
    movl (%rsp), %r8d
    leaq (%rcx,%r8,1), %r8
    movl (%r10,%r8,4), %edx
    # gcd(eax, edx)
.LminStablegcd2:
    testl %edx, %edx
    jz .LminStablegcd2_done
    movl %edx, %esi
    xorl %edx, %edx
    divl %esi
    movl %esi, %eax
    jmp .LminStablegcd2
.LminStablegcd2_done:
    movl %eax, (%r11,%rcx,4)
    incl %ecx
    jmp .LminStablecol_j
.LminStablenext_row:
    shll $1, (%rsp)
    incl %r14d
    jmp .LminStablerow_j
.LminStablebuilt:
    # 二分最小可行 L，答案为 L-1
    movl $1, (%rsp)  # lo
    leal 1(%r12), %eax
    movl %eax, 4(%rsp)  # hi = n + 1（一定可行）
.LminStablebs:
    movl (%rsp), %eax
    movl 4(%rsp), %edx
    cmpl %edx, %eax
    jge .LminStablebs_done
    addl %edx, %eax
    shrl $1, %eax
    movl %eax, 8(%rsp)
    movl %eax, %edi
    call check_len
    testl %eax, %eax
    jz .LminStableinfeasible
    movl 8(%rsp), %eax
    movl %eax, 4(%rsp)
    jmp .LminStablebs
.LminStableinfeasible:
    movl 8(%rsp), %eax
    incl %eax
    movl %eax, (%rsp)
    jmp .LminStablebs
.LminStablebs_done:
    movl (%rsp), %eax
    decl %eax
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

