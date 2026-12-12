# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3583. Count Special Triplets
    # int specialTriplets(int *nums, int numsSize)
    # 枚举中间下标 j，需要 nums[i] == nums[j]*2 == nums[k]。
    # 用 left / right 两个计数数组维护 j 左右两侧每个值出现次数，
    # 对每个 j 累加 left[x*2] * right[x*2]。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .equ ST_MOD, 1000000007
    .equ ST_MAX, 200005
    .bss
    .balign 4
st_left:
    .zero 200005 * 4
st_right:
    .zero 200005 * 4
    .text
    .globl specialTriplets
specialTriplets:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movl %esi, %r13d
    leaq st_left(%rip), %r14
    leaq st_right(%rip), %r15
    xorl %eax, %eax
.LspecialTripletsclear:
    movl $0, (%r14,%rax,4)
    movl $0, (%r15,%rax,4)
    incl %eax
    cmpl $200005, %eax
    jl .LspecialTripletsclear
    xorl %r9d, %r9d
.LspecialTripletsbuild:
    cmpl %r13d, %r9d
    jge .LspecialTripletsbuild_done
    movl (%r12,%r9,4), %ecx
    incl (%r15,%rcx,4)
    incl %r9d
    jmp .LspecialTripletsbuild
.LspecialTripletsbuild_done:
    xorl %ebx, %ebx  # 答案（64 位）
    xorl %r9d, %r9d
.LspecialTripletsloop:
    cmpl %r13d, %r9d
    jge .LspecialTripletsdone
    movl (%r12,%r9,4), %ecx
    decl (%r15,%rcx,4)
    movl %ecx, %edi
    addl %edi, %edi  # x * 2
    cmpl $200000, %edi
    jg .LspecialTripletsafter
    movl (%r14,%rdi,4), %eax
    movl (%r15,%rdi,4), %esi
    imulq %rsi, %rax
    xorl %edx, %edx
    movl $1000000007, %r8d
    divq %r8
    addq %rdx, %rbx
    cmpq %r8, %rbx
    jl .LspecialTripletsafter
    subq %r8, %rbx
.LspecialTripletsafter:
    incl (%r14,%rcx,4)
    incl %r9d
    jmp .LspecialTripletsloop
.LspecialTripletsdone:
    movq %rbx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

