# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3397. Maximum Number of Distinct Elements After Operations
    # int maxDistinctElements(int *nums, int numsSize, int k)
    # 排序后贪心：每个元素尽量取“比上一个已用值大 1”的最小可用值，
    # 并且该值不能超过 nums[i] + k；若超过则这个元素只能放弃。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k
    .bss
    .balign 8
mde_arr:
    .zero 100005 * 8
    .text
    .globl maxDistinctElements
maxDistinctElements:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %esi, %r12d  # n
    movslq %edx, %r13  # k
    leaq mde_arr(%rip), %r14
    xorl %ecx, %ecx
.LmaxDistinctElementscopy:
    cmpl %r12d, %ecx
    jge .LmaxDistinctElementscopied
    movslq (%rdi,%rcx,4), %rax
    movq %rax, (%r14,%rcx,8)
    incl %ecx
    jmp .LmaxDistinctElementscopy
.LmaxDistinctElementscopied:
    movq %r14, %rdi
    movl %r12d, %esi
    call hs64
    movq $9223372036854775808, %r15  # last = 最小整数（尚未使用）
    xorl %ebx, %ebx  # 计数
    xorl %ebp, %ebp  # i
.LmaxDistinctElementsloop:
    cmpl %r12d, %ebp
    jge .LmaxDistinctElementsdone
    movq (%r14,%rbp,8), %r8  # v
    movq %r8, %r9
    subq %r13, %r9  # lo = v - k
    leaq 1(%r15), %r10  # last + 1
    cmpq %r9, %r10
    jg .LmaxDistinctElementscand_ready
    movq %r9, %r10  # cand = max(lo, last + 1)
.LmaxDistinctElementscand_ready:
    leaq (%r8,%r13,1), %r11  # hi = v + k
    cmpq %r11, %r10
    jg .LmaxDistinctElementsnext  # 无法在 [v-k, v+k] 中取到不重复值
    incl %ebx
    movq %r10, %r15
.LmaxDistinctElementsnext:
    incl %ebp
    jmp .LmaxDistinctElementsloop
.LmaxDistinctElementsdone:
    movl %ebx, %eax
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

