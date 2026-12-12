# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3420. Count Non-Decreasing Subarrays After K Operations
    # long long countNonDecreasingSubarrays(int *nums, int numsSize, int k)
    # 从右往左固定窗口左端 l，用单调块（值从栈底到栈顶递增）维护窗口
    # nums[l..r] 的“前缀最大值”分块结构：
    #   - cost = Σ (块值 - nums[i])，即把窗口变成非降序所需的最少操作数；
    #   - 加入 nums[l] 时，把队头（值 <= nums[l]）的块合并，并累加代价；
    #   - 若 cost > k，从右端不断删除元素（该元素的代价增量正好是
    #     最后一个块值 - nums[r]），块内计数减到 0 就弹出。
    # 每个 l 的合法右端数量是 r - l + 1，累加到答案。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k
    .bss
    .balign 4
nd_val:
    .zero 100005 * 4
nd_cnt:
    .zero 100005 * 4
    .text
    .globl countNonDecreasingSubarrays
countNonDecreasingSubarrays:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movl %esi, %r12d  # n
    movq %rdi, %r13  # nums
    movslq %edx, %r14  # k
    leaq nd_val(%rip), %r15
    xorl %ecx, %ecx
.LcountNonDecreasingSubarraysclr:
    cmpl %r12d, %ecx
    jge .LcountNonDecreasingSubarraysclr_done
    movl $0, (%r15,%rcx,4)
    leaq nd_cnt(%rip), %r10
    movl $0, (%r10,%rcx,4)
    incl %ecx
    jmp .LcountNonDecreasingSubarraysclr
.LcountNonDecreasingSubarraysclr_done:
    movl %r12d, (%rsp)  # head
    movl %r12d, 4(%rsp)  # tail
    movq $0, 8(%rsp)  # cost
    movq $0, 16(%rsp)  # ans
    leal -1(%r12), %ebx  # l = n - 1
    leal -1(%r12), %ebp  # r = n - 1
.LcountNonDecreasingSubarraysloop:
    testl %ebx, %ebx
    js .LcountNonDecreasingSubarraysdone
    movl (%r13,%rbx,4), %r8d  # x = nums[l]
    movl $1, %r9d  # 合并后的计数
.LcountNonDecreasingSubarraysmerge:
    movl (%rsp), %ecx  # head
    movl 4(%rsp), %edx  # tail
    cmpl %edx, %ecx
    jge .LcountNonDecreasingSubarraysmerge_done
    movl (%r15,%rcx,4), %r11d
    cmpl %r8d, %r11d
    jg .LcountNonDecreasingSubarraysmerge_done
    movl %r8d, %eax
    subl %r11d, %eax  # x - 块值
    leaq nd_cnt(%rip), %r10
    movl (%r10,%rcx,4), %esi  # 块内元素个数
    movslq %eax, %rax
    movslq %esi, %rsi
    imulq %rsi, %rax
    addq %rax, 8(%rsp)  # cost += (x - val) * cnt
    addl %esi, %r9d
    incl (%rsp)  # head++
    jmp .LcountNonDecreasingSubarraysmerge
.LcountNonDecreasingSubarraysmerge_done:
    decl (%rsp)  # head--
    movl (%rsp), %ecx
    movl %r8d, (%r15,%rcx,4)
    leaq nd_cnt(%rip), %r10
    movl %r9d, (%r10,%rcx,4)
.LcountNonDecreasingSubarraysshrink:
    movq 8(%rsp), %rax
    cmpq %r14, %rax
    jle .LcountNonDecreasingSubarraysshrunk
    movl 4(%rsp), %edx
    decl %edx  # 最后一个块
    movl (%r15,%rdx,4), %esi
    movl %esi, %eax
    subl (%r13,%rbp,4), %eax  # 块值 - nums[r]
    movslq %eax, %rax
    subq %rax, 8(%rsp)
    leaq nd_cnt(%rip), %r10
    decl (%r10,%rdx,4)
    jnz .LcountNonDecreasingSubarraysr_dec
    decl 4(%rsp)  # 块空，弹出
.LcountNonDecreasingSubarraysr_dec:
    decl %ebp  # 丢掉最右端元素
    jmp .LcountNonDecreasingSubarraysshrink
.LcountNonDecreasingSubarraysshrunk:
    movq %rbp, %rax
    subq %rbx, %rax
    incq %rax  # r - l + 1
    addq %rax, 16(%rsp)
    decl %ebx
    jmp .LcountNonDecreasingSubarraysloop
.LcountNonDecreasingSubarraysdone:
    movq 16(%rsp), %rax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

