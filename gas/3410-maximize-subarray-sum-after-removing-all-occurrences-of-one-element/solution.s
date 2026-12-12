# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3410. Maximize Subarray Sum After Removing All Occurrences of One Element
    # long long maxSubarraySum(int *nums, int numsSize)
    # 设前缀和 P[i]，删除值 v 后子数组 (j, i] 的和为
    #   (P[i] - v * cnt_v(i)) - (P[j] - v * cnt_v(j))。
    # 对每个出现过的 v 维护 Q_v 的最小前缀，扫描时交替更新：
    #   low2v[v] = min(low2v[v], low) + v
    #   low2     = min(low2, low2v[v])
    #   low      = min(low, P[i])
    # 答案取 P[i] - min(low, low2)。
    # 每个 v 的状态按下标存放，先排序去重再用二分查找定位。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .bss
    .balign 8
msa_vals:
    .zero 100005 * 8
msa_low:
    .zero 100005 * 8
    .text
    .globl maxSubarraySum
maxSubarraySum:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movl %esi, %r12d  # n
    movq %rdi, %r13  # nums
    leaq msa_vals(%rip), %r14
    leaq msa_low(%rip), %r15
    xorl %ecx, %ecx
.LmaxSubarraySumcopy:
    cmpl %r12d, %ecx
    jge .LmaxSubarraySumcopied
    movslq (%r13,%rcx,4), %rax
    movq %rax, (%r14,%rcx,8)
    incl %ecx
    jmp .LmaxSubarraySumcopy
.LmaxSubarraySumcopied:
    movq %r14, %rdi
    movl %r12d, %esi
    call hs64
    # 就地紧凑成去重升序数组
    xorl %ecx, %ecx
    xorl %ebp, %ebp  # d
.LmaxSubarraySumcompact:
    cmpl %r12d, %ecx
    jge .LmaxSubarraySumcompacted
    movq (%r14,%rcx,8), %rax
    testl %ecx, %ecx
    jz .LmaxSubarraySumkeep
    movq -8(%r14,%rcx,8), %rdx
    cmpq %rdx, %rax
    je .LmaxSubarraySumskip
.LmaxSubarraySumkeep:
    movq %rax, (%r14,%rbp,8)
    incl %ebp
.LmaxSubarraySumskip:
    incl %ecx
    jmp .LmaxSubarraySumcompact
.LmaxSubarraySumcompacted:
    xorl %ecx, %ecx
.LmaxSubarraySuminit:
    cmpl %ebp, %ecx
    jge .LmaxSubarraySuminited
    movq $9223372036854775807, %rax
    movq %rax, (%r15,%rcx,8)
    incl %ecx
    jmp .LmaxSubarraySuminit
.LmaxSubarraySuminited:
    movslq (%r13), %rax
    movq %rax, (%rsp)  # ps
    movq %rax, 8(%rsp)  # largest
    movq $0, 16(%rsp)  # low
    movq $0, 24(%rsp)  # low2
    movl $1, %ebx
.LmaxSubarraySumloop:
    cmpl %r12d, %ebx
    jge .LmaxSubarraySumdone
    movslq (%r13,%rbx,4), %rsi  # v
    xorl %r9d, %r9d
    leal -1(%rbp), %r10d
.LmaxSubarraySumbs:
    cmpl %r10d, %r9d
    jg .LmaxSubarraySumnext
    leal (%r9,%r10,1), %r11d
    sarl $1, %r11d
    movq (%r14,%r11,8), %rax
    cmpq %rsi, %rax
    je .LmaxSubarraySumidx
    jl .LmaxSubarraySumbs_right
    leal -1(%r11), %r10d
    jmp .LmaxSubarraySumbs
.LmaxSubarraySumbs_right:
    leal 1(%r11), %r9d
    jmp .LmaxSubarraySumbs
.LmaxSubarraySumidx:
    movq (%r15,%r11,8), %rax  # low2v
    movq 16(%rsp), %rcx  # low
    cmpq %rcx, %rax
    jle .LmaxSubarraySumt_ok
    movq %rcx, %rax
.LmaxSubarraySumt_ok:
    addq %rsi, %rax
    movq %rax, (%r15,%r11,8)
    movq 24(%rsp), %rcx
    cmpq %rcx, %rax
    jge .LmaxSubarraySuml2
    movq %rax, 24(%rsp)
.LmaxSubarraySuml2:
    movq (%rsp), %rcx  # ps
    movq 16(%rsp), %rax
    cmpq %rcx, %rax
    jle .LmaxSubarraySuml1
    movq %rcx, 16(%rsp)
.LmaxSubarraySuml1:
    movq (%rsp), %rax
    addq %rsi, %rax
    movq %rax, (%rsp)
    movq 16(%rsp), %rcx
    movq 24(%rsp), %rdx
    cmpq %rdx, %rcx
    jle .LmaxSubarraySumm
    movq %rdx, %rcx
.LmaxSubarraySumm:
    movq (%rsp), %rax
    subq %rcx, %rax
    cmpq 8(%rsp), %rax
    jle .LmaxSubarraySumnext
    movq %rax, 8(%rsp)
.LmaxSubarraySumnext:
    incl %ebx
    jmp .LmaxSubarraySumloop
.LmaxSubarraySumdone:
    movq 8(%rsp), %rax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # hs64: 升序堆排序，rdi = qword 数组，esi = 元素个数
hs64:
    pushq %rbx
    movl %esi, %r11d
    cmpl $2, %r11d
    jl .Lhs64hdone
    movl %r11d, %ebx
    sarl $1, %ebx
    decl %ebx
.Lhs64hbuild:
    js .Lhs64hext_start
    movl %ebx, %r9d
    movl %r11d, %r10d
    call hs64_sift
    decl %ebx
    jmp .Lhs64hbuild
.Lhs64hext_start:
    movl %r11d, %ebx
    decl %ebx
.Lhs64hext:
    testl %ebx, %ebx
    jle .Lhs64hdone
    movq (%rdi), %rax
    movq (%rdi,%rbx,8), %rcx
    movq %rcx, (%rdi)
    movq %rax, (%rdi,%rbx,8)
    xorl %r9d, %r9d
    movl %ebx, %r10d
    call hs64_sift
    decl %ebx
    jmp .Lhs64hext
.Lhs64hdone:
    popq %rbx
    ret
    # rdi = 数组，r9d = 下沉起点，r10d = 堆大小
hs64_sift:
.Lhs64_siftsloop:
    leal 1(%r9,%r9,1), %eax
    cmpl %r10d, %eax
    jge .Lhs64_siftsret
    leal 1(%rax), %edx
    cmpl %r10d, %edx
    jge .Lhs64_siftschild
    movq (%rdi,%rax,8), %rcx
    movq (%rdi,%rdx,8), %rsi
    cmpq %rcx, %rsi
    jle .Lhs64_siftschild
    movl %edx, %eax
.Lhs64_siftschild:
    movq (%rdi,%rax,8), %rcx
    movq (%rdi,%r9,8), %rdx
    cmpq %rdx, %rcx
    jle .Lhs64_siftsret
    movq %rcx, (%rdi,%r9,8)
    movq %rdx, (%rdi,%rax,8)
    movl %eax, %r9d
    jmp .Lhs64_siftsloop
.Lhs64_siftsret:
    ret
    .section .note.GNU-stack,"",@progbits

