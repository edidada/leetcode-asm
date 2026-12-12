# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3411. Maximum Subarray With Equal Products
    # int maxLength(int *nums, int numsSize)
    # 枚举左端点并向右扩展，同时维护乘积 product 与最小公倍数 lcm。
    # 因为 lcm <= product，一旦 product 超过 1e9（题目中 nums[i] <= 10，
    # lcm 最多 2520）就不可能再相等，直接结束本次扩展。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl maxLength
maxLength:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbp  # nums
    movl %esi, %r11d  # n
    movl $1, %ebx  # best = 1
    xorl %r12d, %r12d  # i
.LmaxLengthouter:
    cmpl %r11d, %r12d
    jge .LmaxLengthdone
    movq $1, %r14  # product
    movq $1, %r15  # lcm
    movl %r12d, %r13d  # j
.LmaxLengthinner:
    cmpl %r11d, %r13d
    jge .LmaxLengthnext_outer
    movl (%rbp,%r13,4), %r10d  # x
    movslq %r10d, %rcx
    imulq %rcx, %r14
    cmpq $1000000000, %r14
    jg .LmaxLengthnext_outer  # 乘积超过上限，继续扩展只会更大
    # gcd(lcm, x)
    movq %r15, %r8
    movslq %r10d, %r9
.LmaxLengthgcd:
    testq %r9, %r9
    jz .LmaxLengthgcd_done
    movq %r8, %rax
    xorl %edx, %edx
    divq %r9
    movq %r9, %r8
    movq %rdx, %r9
    jmp .LmaxLengthgcd
.LmaxLengthgcd_done:
    movq %r15, %rax
    xorl %edx, %edx
    divq %r8
    movslq %r10d, %rcx
    imulq %rcx, %rax
    movq %rax, %r15  # lcm = lcm / g * x
    cmpq %r15, %r14
    jne .LmaxLengthinner_next
    movl %r13d, %eax
    subl %r12d, %eax
    incl %eax  # 长度 j - i + 1
    cmpl %ebx, %eax
    jle .LmaxLengthinner_next
    movl %eax, %ebx
.LmaxLengthinner_next:
    incl %r13d
    jmp .LmaxLengthinner
.LmaxLengthnext_outer:
    incl %r12d
    jmp .LmaxLengthouter
.LmaxLengthdone:
    movl %ebx, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

