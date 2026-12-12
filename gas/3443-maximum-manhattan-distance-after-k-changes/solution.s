# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3443. Maximum Manhattan Distance After K Changes
    # int maxDistance(char *s, int k)
    # For every prefix and every choice of target quadrant, moves pointing the
    # wrong way can be flipped with the k changes.  If pos moves already point
    # the right way and neg do not, the best distance is
    # pos - neg + 2 * min(k, neg).
    #
    # System V AMD64 ABI: rdi = s, esi = k, return value eax
    .text
    .globl maxDistance
maxDistance:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    xorl %r8d, %r8d  # E
    xorl %r9d, %r9d  # W
    xorl %r10d, %r10d  # N
    xorl %r11d, %r11d  # S
    xorl %r12d, %r12d  # best
    xorl %ecx, %ecx  # length of current prefix
.LmaxDistancechar_loop:
    movzbl (%rdi,%rcx,1), %eax
    testb %al, %al
    jz .LmaxDistancedone_chars
    cmpb $78, %al
    je .LmaxDistanceis_n
    cmpb $83, %al
    je .LmaxDistanceis_s
    cmpb $69, %al
    je .LmaxDistanceis_e
    incl %r9d  # W
    jmp .LmaxDistancenext_char
.LmaxDistanceis_n:
    incl %r10d
    jmp .LmaxDistancenext_char
.LmaxDistanceis_s:
    incl %r11d
    jmp .LmaxDistancenext_char
.LmaxDistanceis_e:
    incl %r8d
.LmaxDistancenext_char:
    incl %ecx
    # target (+, +): E and N are good
    movl %r8d, %r13d
    addl %r10d, %r13d
    movl %ecx, %r14d
    subl %r13d, %r14d
    movl %r14d, %eax
    cmpl %esi, %eax
    cmovgl %esi, %eax
    addl %eax, %eax
    subl %r14d, %r13d
    addl %r13d, %eax
    cmpl %r12d, %eax
    cmovgl %eax, %r12d
    # target (+, -): E and S are good
    movl %r8d, %r13d
    addl %r11d, %r13d
    movl %ecx, %r14d
    subl %r13d, %r14d
    movl %r14d, %eax
    cmpl %esi, %eax
    cmovgl %esi, %eax
    addl %eax, %eax
    subl %r14d, %r13d
    addl %r13d, %eax
    cmpl %r12d, %eax
    cmovgl %eax, %r12d
    # target (-, +): W and N are good
    movl %r9d, %r13d
    addl %r10d, %r13d
    movl %ecx, %r14d
    subl %r13d, %r14d
    movl %r14d, %eax
    cmpl %esi, %eax
    cmovgl %esi, %eax
    addl %eax, %eax
    subl %r14d, %r13d
    addl %r13d, %eax
    cmpl %r12d, %eax
    cmovgl %eax, %r12d
    # target (-, -): W and S are good
    movl %r9d, %r13d
    addl %r11d, %r13d
    movl %ecx, %r14d
    subl %r13d, %r14d
    movl %r14d, %eax
    cmpl %esi, %eax
    cmovgl %esi, %eax
    addl %eax, %eax
    subl %r14d, %r13d
    addl %r13d, %eax
    cmpl %r12d, %eax
    cmovgl %eax, %r12d
    jmp .LmaxDistancechar_loop
.LmaxDistancedone_chars:
    movl %r12d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

