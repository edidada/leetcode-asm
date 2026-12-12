# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2136. Earliest Possible Day of Full Bloom
    # int earliestFullBloom(int* plantTime, int plantTimeSize, int* growTime, int growTimeSize)
    #
    # 生长时间长的先种。growTime 取值范围小，用计数桶按 growTime 分组累加 plantTime，
    # 从大到小遍历桶：acc += 该组种植总时长，答案取 max(acc + growTime)。
    .bss
bsum36:
    .zero 100005 * 8
    .text
    .globl earliestFullBloom
earliestFullBloom:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %rbx  # plantTime
    movq %rdx, %r12  # growTime
    movl %esi, %r13d  # n
    leaq bsum36(%rip), %rdi
    xorl %ecx, %ecx
.LearliestFullBloomzb:
    cmpl $100005, %ecx
    jge .LearliestFullBloomzbd
    movslq %ecx, %rax
    movq $0, (%rdi,%rax,8)
    incl %ecx
    jmp .LearliestFullBloomzb
.LearliestFullBloomzbd:
    xorl %ecx, %ecx
.LearliestFullBloomacc:
    cmpl %r13d, %ecx
    jge .LearliestFullBloomaccd
    movslq %ecx, %rax
    movslq (%r12,%rax,4), %rdx  # growTime[i]
    movslq (%rbx,%rax,4), %r9  # plantTime[i]
    leaq bsum36(%rip), %rdi
    addq %r9, (%rdi,%rdx,8)
    incl %ecx
    jmp .LearliestFullBloomacc
.LearliestFullBloomaccd:
    xorq %r14, %r14  # acc
    xorq %r15, %r15  # ans
    movl $100004, %ebp
.LearliestFullBloomscan:
    cmpl $0, %ebp
    jl .LearliestFullBloomdone
    leaq bsum36(%rip), %rdi
    movslq %ebp, %rax
    movq (%rdi,%rax,8), %r8
    testq %r8, %r8
    jz .LearliestFullBloomnx
    addq %r8, %r14
    movq %r14, %r10
    movslq %ebp, %r11
    addq %r11, %r10
    cmpq %r15, %r10
    jle .LearliestFullBloomnx
    movq %r10, %r15
.LearliestFullBloomnx:
    decl %ebp
    jmp .LearliestFullBloomscan
.LearliestFullBloomdone:
    movq %r15, %rax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

