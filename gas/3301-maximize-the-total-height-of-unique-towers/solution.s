# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3301. Maximize the Total Height of Unique Towers
    # long long maximumTotalSum(int *maximumHeight, int maximumHeightSize)
    # 贪心：把所有上限降序排列，每座塔取不超过自身上限且严格低于前一座塔的高度。
    #
    # System V AMD64 ABI: rdi = maximumHeight, esi = maximumHeightSize, 返回值 rax
    .bss
    .balign 4
t3301_buf:
    .zero 100005 * 4
    .text
    .globl maximumTotalSum
maximumTotalSum:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %esi, %r12d  # n
    leaq t3301_buf(%rip), %r13
    # 复制输入，避免修改调用方数组
    xorl %ecx, %ecx
.LmaximumTotalSumcopy:
    cmpl %r12d, %ecx
    jge .LmaximumTotalSumsort
    movl (%rdi,%rcx,4), %eax
    movl %eax, (%r13,%rcx,4)
    incl %ecx
    jmp .LmaximumTotalSumcopy
.LmaximumTotalSumsort:
    movq %r13, %rdi
    movl %r12d, %esi
    call t3301_sort  # 升序堆排序
    movq $9223372036854775807, %r14  # prev = 无穷大
    xorl %ebx, %ebx  # total
    movl %r12d, %ecx
    decl %ecx
.LmaximumTotalSumloop:
    testl %ecx, %ecx
    js .LmaximumTotalSumdone
    movslq (%r13,%rcx,4), %rax
    leaq -1(%r14), %r8  # 上一座塔高度减一
    cmpq %r8, %rax
    cmovgq %r8, %rax  # h = min(a[i], prev - 1)
    testq %rax, %rax
    jle .LmaximumTotalSumbad  # 高度必须为正
    addq %rax, %rbx
    movq %rax, %r14
    decl %ecx
    jmp .LmaximumTotalSumloop
.LmaximumTotalSumdone:
    movq %rbx, %rax
    jmp .LmaximumTotalSumret
.LmaximumTotalSumbad:
    movq $-1, %rax
.LmaximumTotalSumret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # ---------------------------------------------------------------
    # t3301_sort: 原地升序堆排序
    #   rdi = 数组, esi = 长度
    # ---------------------------------------------------------------
t3301_sort:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movl %esi, %r13d
    movl %r13d, %r14d
    sarl $1, %r14d
    decl %r14d  # i = n/2 - 1
.Lt3301_sortbuild:
    testl %r14d, %r14d
    js .Lt3301_sortbuild_done
    movq %r12, %rdi
    movl %r14d, %esi
    movl %r13d, %edx
    call t3301_sift
    decl %r14d
    jmp .Lt3301_sortbuild
.Lt3301_sortbuild_done:
    movl %r13d, %r14d
    decl %r14d
.Lt3301_sortextract:
    cmpl $0, %r14d
    jle .Lt3301_sortdone
    movl (%r12), %eax
    movl (%r12,%r14,4), %ecx
    movl %ecx, (%r12)
    movl %eax, (%r12,%r14,4)
    movq %r12, %rdi
    xorl %esi, %esi
    movl %r14d, %edx
    call t3301_sift
    decl %r14d
    jmp .Lt3301_sortextract
.Lt3301_sortdone:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # ---------------------------------------------------------------
    # t3301_sift: 最大堆下沉
    #   rdi = 数组, esi = 起点, edx = 堆大小
    # ---------------------------------------------------------------
t3301_sift:
    movl %esi, %r8d  # i
.Lt3301_siftloop:
    leal 1(,%r8,2), %r9d  # l = 2*i + 1
    cmpl %edx, %r9d
    jge .Lt3301_siftdone
    movl %r8d, %r10d  # largest = i
    movl (%rdi,%r9,4), %eax
    cmpl (%rdi,%r8,4), %eax
    jle .Lt3301_siftcheck_r
    movl %r9d, %r10d
.Lt3301_siftcheck_r:
    leal 1(%r9), %r11d  # r = l + 1
    cmpl %edx, %r11d
    jge .Lt3301_siftmaybe_swap
    movl (%rdi,%r11,4), %eax
    cmpl (%rdi,%r10,4), %eax
    jle .Lt3301_siftmaybe_swap
    movl %r11d, %r10d
.Lt3301_siftmaybe_swap:
    cmpl %r8d, %r10d
    je .Lt3301_siftdone
    movl (%rdi,%r8,4), %eax
    movl (%rdi,%r10,4), %ecx
    movl %ecx, (%rdi,%r8,4)
    movl %eax, (%rdi,%r10,4)
    movl %r10d, %r8d
    jmp .Lt3301_siftloop
.Lt3301_siftdone:
    ret
    .section .note.GNU-stack,"",@progbits

