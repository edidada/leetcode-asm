# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3346. Maximum Frequency of an Element After Performing Operations I
    # int maxFrequency(int *nums, int numsSize, int k, int numOperations)
    # 一次操作可以把某个下标加上 [-k,k] 中的任意整数，且每个下标最多操作一次。
    # 对目标值 v，能变成 v 的元素区间为 [v-k, v+k]，其中本来等于 v 的元素
    # 不需要操作。因此频率 = cnt[v] + min(区间内其他元素数, numOperations)。
    # 最优 v 只需检查每个 nums[i]-k、nums[i]、nums[i]+k（排序后二分计数）。
    #
    # System V AMD64 ABI: rdi = nums, esi = n, edx = k, ecx = numOperations
    # 对候选目标值 v（r9）计算频率并更新 r15d
    .bss
    .balign 4
mf_arr:
    .zero 100000 * 4
    .text
    .globl maxFrequency
maxFrequency:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %esi, %r12d  # n
    movslq %edx, %r13  # k
    movl %ecx, %r14d  # numOperations
    movq %rdi, %rbp  # 原数组
    leaq mf_arr(%rip), %rbx
    # 清空静态数组
    movq %rbx, %rdi
    xorl %eax, %eax
    movl $100000, %ecx
    rep stosl
    # 复制到静态数组
    movq %rbp, %rsi
    movq %rbx, %rdi
    movl %r12d, %ecx
    rep movsl
    # 堆排序（升序）
    cmpl $2, %r12d
    jl .LmaxFrequencysorted
    movl %r12d, %ebp
    shrl $1, %ebp
    decl %ebp
.LmaxFrequencybuild:
    movq %rbx, %rdi
    movl %ebp, %esi
    movl %r12d, %edx
    call sift_int
    decl %ebp
    jns .LmaxFrequencybuild
    movl %r12d, %ebp
    decl %ebp
.LmaxFrequencyextract:
    movl (%rbx), %eax
    movl (%rbx,%rbp,4), %ecx
    movl %ecx, (%rbx)
    movl %eax, (%rbx,%rbp,4)
    movq %rbx, %rdi
    xorl %esi, %esi
    movl %ebp, %edx
    call sift_int
    decl %ebp
    jnz .LmaxFrequencyextract
.LmaxFrequencysorted:
    xorl %ebp, %ebp  # i
    xorl %r15d, %r15d  # answer
.LmaxFrequencyloop:
    cmpl %r12d, %ebp
    jge .LmaxFrequencydone
    movslq (%rbx,%rbp,4), %r9
    subq %r13, %r9
    leaq (%r9,%r13,1), %rdx  # v + k
    movq %rbx, %rdi
    movl %r12d, %esi
    call ub
    movl %eax, %r10d
    movq %r9, %rdx
    subq %r13, %rdx  # v - k
    movq %rbx, %rdi
    movl %r12d, %esi
    call lb
    subl %eax, %r10d  # s = 区间内元素数
    movq %rbx, %rdi
    movl %r12d, %esi
    movq %r9, %rdx
    call ub
    movl %eax, %r11d
    movq %rbx, %rdi
    movl %r12d, %esi
    movq %r9, %rdx
    call lb
    subl %eax, %r11d  # c = cnt[v]
    movl %r10d, %eax
    subl %r11d, %eax  # 可调整的其他元素数
    cmpl %r14d, %eax
    jle .LmaxFrequencymacro_EVAL_1no_cap
    movl %r14d, %eax
.LmaxFrequencymacro_EVAL_1no_cap:
    addl %r11d, %eax
    cmpl %r15d, %eax
    jle .LmaxFrequencymacro_EVAL_1skip
    movl %eax, %r15d
.LmaxFrequencymacro_EVAL_1skip:
    movslq (%rbx,%rbp,4), %r9
    leaq (%r9,%r13,1), %rdx  # v + k
    movq %rbx, %rdi
    movl %r12d, %esi
    call ub
    movl %eax, %r10d
    movq %r9, %rdx
    subq %r13, %rdx  # v - k
    movq %rbx, %rdi
    movl %r12d, %esi
    call lb
    subl %eax, %r10d  # s = 区间内元素数
    movq %rbx, %rdi
    movl %r12d, %esi
    movq %r9, %rdx
    call ub
    movl %eax, %r11d
    movq %rbx, %rdi
    movl %r12d, %esi
    movq %r9, %rdx
    call lb
    subl %eax, %r11d  # c = cnt[v]
    movl %r10d, %eax
    subl %r11d, %eax  # 可调整的其他元素数
    cmpl %r14d, %eax
    jle .LmaxFrequencymacro_EVAL_2no_cap
    movl %r14d, %eax
.LmaxFrequencymacro_EVAL_2no_cap:
    addl %r11d, %eax
    cmpl %r15d, %eax
    jle .LmaxFrequencymacro_EVAL_2skip
    movl %eax, %r15d
.LmaxFrequencymacro_EVAL_2skip:
    movslq (%rbx,%rbp,4), %r9
    addq %r13, %r9
    leaq (%r9,%r13,1), %rdx  # v + k
    movq %rbx, %rdi
    movl %r12d, %esi
    call ub
    movl %eax, %r10d
    movq %r9, %rdx
    subq %r13, %rdx  # v - k
    movq %rbx, %rdi
    movl %r12d, %esi
    call lb
    subl %eax, %r10d  # s = 区间内元素数
    movq %rbx, %rdi
    movl %r12d, %esi
    movq %r9, %rdx
    call ub
    movl %eax, %r11d
    movq %rbx, %rdi
    movl %r12d, %esi
    movq %r9, %rdx
    call lb
    subl %eax, %r11d  # c = cnt[v]
    movl %r10d, %eax
    subl %r11d, %eax  # 可调整的其他元素数
    cmpl %r14d, %eax
    jle .LmaxFrequencymacro_EVAL_3no_cap
    movl %r14d, %eax
.LmaxFrequencymacro_EVAL_3no_cap:
    addl %r11d, %eax
    cmpl %r15d, %eax
    jle .LmaxFrequencymacro_EVAL_3skip
    movl %eax, %r15d
.LmaxFrequencymacro_EVAL_3skip:
    incl %ebp
    jmp .LmaxFrequencyloop
.LmaxFrequencydone:
    movl %r15d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # int lb(int *a, int n, long long key)：第一个 >= key 的下标
lb:
    pushq %r9
    xorl %eax, %eax
    movl %esi, %ecx
.Llbl:
    cmpl %ecx, %eax
    jge .Llbd
    movl %eax, %r8d
    addl %ecx, %r8d
    shrl $1, %r8d
    movslq (%rdi,%r8,4), %r9
    cmpq %rdx, %r9
    jl .Llbright
    movl %r8d, %ecx
    jmp .Llbl
.Llbright:
    leal 1(%r8), %eax
    jmp .Llbl
.Llbd:
    popq %r9
    ret
    # int ub(int *a, int n, long long key)：第一个 > key 的下标
ub:
    pushq %r9
    xorl %eax, %eax
    movl %esi, %ecx
.Lubl:
    cmpl %ecx, %eax
    jge .Lubd
    movl %eax, %r8d
    addl %ecx, %r8d
    shrl $1, %r8d
    movslq (%rdi,%r8,4), %r9
    cmpq %rdx, %r9
    jle .Lubright
    movl %r8d, %ecx
    jmp .Lubl
.Lubright:
    leal 1(%r8), %eax
    jmp .Lubl
.Lubd:
    popq %r9
    ret
    # void sift_int(int *a, int start, int end)：end 为开区间
sift_int:
    movl %esi, %eax
    movl (%rdi,%rax,4), %r8d
.Lsift_intloop:
    leal 1(,%rax,2), %ecx
    cmpl %edx, %ecx
    jge .Lsift_intplace
    leal 1(%rcx), %r9d
    cmpl %edx, %r9d
    jge .Lsift_intno_right
    movl (%rdi,%rcx,4), %r10d
    movl (%rdi,%r9,4), %r11d
    cmpl %r10d, %r11d
    jle .Lsift_intno_right
    movl %r9d, %ecx
.Lsift_intno_right:
    movl (%rdi,%rcx,4), %r9d
    cmpl %r9d, %r8d
    jge .Lsift_intplace
    movl %r9d, (%rdi,%rax,4)
    movl %ecx, %eax
    jmp .Lsift_intloop
.Lsift_intplace:
    movl %r8d, (%rdi,%rax,4)
    ret
    .section .note.GNU-stack,"",@progbits

