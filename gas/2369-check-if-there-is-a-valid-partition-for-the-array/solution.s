# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2369. Check if There is a Valid Partition For The Array
    # bool validPartition(int* nums, int numsSize)
    .bss
dp2369:
    .zero 100005 * 4
    .text
    .globl validPartition
validPartition:
    pushq %rbx
    movq %rdi, %rbx
    movl %esi, %r8d  # n
    leaq dp2369(%rip), %rdi
    xorl %ecx, %ecx
.LvalidPartitionz:
    cmpl %r8d, %ecx
    jg .LvalidPartitionzd
    movslq %ecx, %rax
    movl $0, (%rdi,%rax,4)
    incl %ecx
    jmp .LvalidPartitionz
.LvalidPartitionzd:
    movl $1, (%rdi)  # dp[0] = 1
    movl $1, %ecx  # i
.LvalidPartitioni:
    cmpl %r8d, %ecx
    jge .LvalidPartitionid
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %r9d  # nums[i]
    movl -4(%rbx,%rax,4), %r10d  # nums[i-1]
    # 两块相同
    cmpl %r10d, %r9d
    jne .LvalidPartitiont3
    movslq %ecx, %rax
    decq %rax  # i-1
    cmpl $0, (%rdi,%rax,4)  # dp[i-1]
    je .LvalidPartitiont3
    movslq %ecx, %rax
    incq %rax
    movl $1, (%rdi,%rax,4)
    jmp .LvalidPartitionnxt
.LvalidPartitiont3:
    cmpl $2, %ecx
    jl .LvalidPartitionnxt
    movslq %ecx, %rax
    movl -8(%rbx,%rax,4), %r11d  # nums[i-2]
    movslq %ecx, %rax
    subq $2, %rax  # i-2
    cmpl $0, (%rdi,%rax,4)  # dp[i-2]
    je .LvalidPartitionnxt
    # 三块相同
    cmpl %r10d, %r9d
    jne .LvalidPartitioncons
    cmpl %r11d, %r10d
    jne .LvalidPartitioncons
    movslq %ecx, %rax
    incq %rax
    movl $1, (%rdi,%rax,4)
    jmp .LvalidPartitionnxt
.LvalidPartitioncons:
    # 连续递增三块
    movl %r11d, %eax
    incl %eax
    cmpl %eax, %r10d
    jne .LvalidPartitionnxt
    incl %eax
    cmpl %eax, %r9d
    jne .LvalidPartitionnxt
    movslq %ecx, %rax
    incq %rax
    movl $1, (%rdi,%rax,4)
.LvalidPartitionnxt:
    incl %ecx
    jmp .LvalidPartitioni
.LvalidPartitionid:
    movslq %r8d, %rax
    movl (%rdi,%rax,4), %eax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

