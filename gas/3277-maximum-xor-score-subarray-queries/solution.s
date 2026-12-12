# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3277. Maximum XOR Score Subarray Queries
    # int *maximumSubarrayXor(int *nums, int numsSize, int **queries,
    #                         int queriesSize, int *queriesColSize, int *returnSize)
    # score(i,j) = score(i,j-1) xor score(i+1,j)，score(i,i)=nums[i]；
    # mx(i,j) = max(score(i,j), mx(i+1,j), mx(i,j-1))。
    # 按区间长度递增填表，查询直接取 mx(l,r)。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = queries,
    #                     ecx = queriesSize, r8 = queriesColSize, r9 = returnSize
    .bss
    .balign 16
xr_score:
    .zero 1000000 * 4
xr_max:
    .zero 1000000 * 4
xr_out:
    .zero 100000 * 4
    .text
    .globl maximumSubarrayXor
maximumSubarrayXor:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movq %rdx, %rbx  # queries
    movl %ecx, %r15d  # queriesSize
    movl %ecx, (%r9)
    movl %esi, %esi  # 清零高 32 位
    # 清空 DP 表（n*n）
    movl %esi, %eax
    imull %esi, %eax
    movl %eax, %ecx
    leaq xr_score(%rip), %rdi
    xorl %eax, %eax
    rep stosl
    movl %esi, %eax
    imull %esi, %eax
    movl %eax, %ecx
    leaq xr_max(%rip), %rdi
    xorl %eax, %eax
    rep stosl
    leaq xr_score(%rip), %r14
    leaq xr_max(%rip), %r13
    movl $1, %r8d  # len
.LmaximumSubarrayXorlen:
    cmpl %esi, %r8d
    jg .LmaximumSubarrayXorqueries
    movl $0, %r9d  # i
    movl %esi, %r10d
    subl %r8d, %r10d
    incl %r10d  # i 的个数
.LmaximumSubarrayXori:
    cmpl %r10d, %r9d
    jge .LmaximumSubarrayXornext_len
    movl %r9d, %eax
    imull %esi, %eax  # i*n
    leal -1(%r9,%r8,1), %edx  # j
    addl %edx, %eax  # idx = i*n + j
    movslq %eax, %r11
    cmpl $1, %r8d
    jne .LmaximumSubarrayXorcomb
    movslq %r9d, %rcx
    movl (%r12,%rcx,4), %ecx
    jmp .LmaximumSubarrayXorstore
.LmaximumSubarrayXorcomb:
    movl -4(%r14,%r11,4), %ecx  # score(i,j-1)
    leaq (%r11,%rsi,1), %rax
    xorl (%r14,%rax,4), %ecx  # ^ score(i+1,j)
.LmaximumSubarrayXorstore:
    movl %ecx, (%r14,%r11,4)
    movl %ecx, %edx
    cmpl $1, %r8d
    jne .LmaximumSubarrayXormaxx
    jmp .LmaximumSubarrayXormxstore
.LmaximumSubarrayXormaxx:
    movl -4(%r13,%r11,4), %eax
    cmpl %edx, %eax
    jle .LmaximumSubarrayXormx2
    movl %eax, %edx
.LmaximumSubarrayXormx2:
    leaq (%r11,%rsi,1), %rax
    movl (%r13,%rax,4), %eax
    cmpl %edx, %eax
    jle .LmaximumSubarrayXormxstore
    movl %eax, %edx
.LmaximumSubarrayXormxstore:
    movl %edx, (%r13,%r11,4)
    incl %r9d
    jmp .LmaximumSubarrayXori
.LmaximumSubarrayXornext_len:
    incl %r8d
    jmp .LmaximumSubarrayXorlen
.LmaximumSubarrayXorqueries:
    leaq xr_out(%rip), %rdi
    xorl %eax, %eax
    movl %r15d, %ecx
    rep stosl
    xorl %r8d, %r8d
.LmaximumSubarrayXorq:
    cmpl %r15d, %r8d
    jge .LmaximumSubarrayXorqdone
    movq (%rbx,%r8,8), %rax
    movslq (%rax), %rcx  # l
    movslq 4(%rax), %rdx  # r
    imull %esi, %ecx
    addl %edx, %ecx  # idx
    leaq xr_max(%rip), %rax
    movslq %ecx, %rcx
    movl (%rax,%rcx,4), %eax
    leaq xr_out(%rip), %rdx
    movl %eax, (%rdx,%r8,4)
    incl %r8d
    jmp .LmaximumSubarrayXorq
.LmaximumSubarrayXorqdone:
    leaq xr_out(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

