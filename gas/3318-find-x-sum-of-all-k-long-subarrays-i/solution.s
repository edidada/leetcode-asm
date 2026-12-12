# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3318. Find X-Sum of All K-Long Subarrays I
    # int *findXSum(int *nums, int numsSize, int k, int x, int *returnSize)
    # 对每个长度为 k 的窗口重新统计频率，再按 (频率, 数值) 选出前 x 个不同的值。
    # nums[i] <= 50，因此用固定大小的频率数组即可。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, ecx = x, r8 = returnSize
    .bss
    .balign 4
t3318_freq:
    .zero 55 * 4
t3318_used:
    .zero 55 * 1
t3318_res:
    .zero 105 * 4
    .text
    .globl findXSum
findXSum:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    movl %ecx, %r15d  # x
    movq %r8, %rbx  # returnSize
    leaq t3318_res(%rip), %r9
    # 清空输出缓冲
    leaq t3318_res(%rip), %rdi
    xorl %eax, %eax
    movl %r13d, %ecx
    rep stosl
    movl %r13d, %eax
    subl %r14d, %eax
    incl %eax  # 窗口数
    testl %eax, %eax
    jle .LfindXSumempty
    movl %eax, (%rbx)
    movl %eax, %ebp
    xorl %r10d, %r10d  # 窗口起点
.LfindXSumwin:
    cmpl %ebp, %r10d
    jge .LfindXSumdone
    # 清空频率与已选标记
    leaq t3318_freq(%rip), %r11
    xorl %ecx, %ecx
.LfindXSumcf:
    cmpl $52, %ecx
    jge .LfindXSumcu
    movl $0, (%r11,%rcx,4)
    incl %ecx
    jmp .LfindXSumcf
.LfindXSumcu:
    leaq t3318_used(%rip), %r8
    xorl %ecx, %ecx
.LfindXSumcu2:
    cmpl $52, %ecx
    jge .LfindXSumcount
    movb $0, (%r8,%rcx,1)
    incl %ecx
    jmp .LfindXSumcu2
.LfindXSumcount:
    movl %r10d, %ecx
    movl %r10d, %edx
    addl %r14d, %edx
.LfindXSumcnt:
    cmpl %edx, %ecx
    jge .LfindXSumpick
    movslq (%r12,%rcx,4), %rax
    incl (%r11,%rax,4)
    incl %ecx
    jmp .LfindXSumcnt
.LfindXSumpick:
    xorl %esi, %esi  # 当前窗口的 x-sum
    xorl %edx, %edx  # 已选个数
.LfindXSumpt:
    cmpl %r15d, %edx
    jge .LfindXSumstore
    xorl %eax, %eax  # 最佳值
    movl $1, %ecx
.LfindXSumscan:
    cmpl $51, %ecx
    jge .LfindXSumtaken
    cmpl $0, (%r11,%rcx,4)
    jle .LfindXSumscan_next
    cmpb $0, (%r8,%rcx,1)
    jne .LfindXSumscan_next
    testl %eax, %eax
    jz .LfindXSumsetbest
    movl (%r11,%rcx,4), %edi
    cmpl (%r11,%rax,4), %edi
    jg .LfindXSumsetbest
    jl .LfindXSumscan_next
    cmpl %eax, %ecx
    jle .LfindXSumscan_next
.LfindXSumsetbest:
    movl %ecx, %eax
.LfindXSumscan_next:
    incl %ecx
    jmp .LfindXSumscan
.LfindXSumtaken:
    testl %eax, %eax
    jz .LfindXSumstore  # 没有更多不同的值
    movb $1, (%r8,%rax,1)
    movl (%r11,%rax,4), %ecx
    imull %eax, %ecx
    addl %ecx, %esi
    incl %edx
    jmp .LfindXSumpt
.LfindXSumstore:
    movl %esi, (%r9,%r10,4)
    incl %r10d
    jmp .LfindXSumwin
.LfindXSumempty:
    movl $0, (%rbx)
.LfindXSumdone:
    movq %r9, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

