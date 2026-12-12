# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2780. Minimum Index of a Valid Split
    # int minimumIndex(int* nums, int numsSize)
    .text
    .globl minimumIndex
minimumIndex:
    pushq %rbx
    pushq %r12
    movq %rdi, %rbx
    movl %esi, %r12d  # n
    # Boyer-Moore
    xorl %r8d, %r8d  # cand
    xorl %r9d, %r9d  # cnt
    xorl %ecx, %ecx
.LminimumIndexbm:
    cmpl %r12d, %ecx
    jge .LminimumIndexbmd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    testl %r9d, %r9d
    jnz .LminimumIndexdec
    movl %edx, %r8d
    movl $1, %r9d
    jmp .LminimumIndexbn
.LminimumIndexdec:
    cmpl %edx, %r8d
    jne .LminimumIndexdd
    incl %r9d
    jmp .LminimumIndexbn
.LminimumIndexdd:
    decl %r9d
.LminimumIndexbn:
    incl %ecx
    jmp .LminimumIndexbm
.LminimumIndexbmd:
    # 统计候选总数
    xorl %r10d, %r10d
    xorl %ecx, %ecx
.LminimumIndextc:
    cmpl %r12d, %ecx
    jge .LminimumIndextcd
    movslq %ecx, %rax
    cmpl %r8d, (%rbx,%rax,4)
    jne .LminimumIndextn
    incl %r10d
.LminimumIndextn:
    incl %ecx
    jmp .LminimumIndextc
.LminimumIndextcd:
    # 前缀扫描
    xorl %r11d, %r11d  # 前缀中候选个数
    xorl %ecx, %ecx
.LminimumIndexp:
    cmpl %r12d, %ecx
    jge .LminimumIndexno
    movslq %ecx, %rax
    cmpl %r8d, (%rbx,%rax,4)
    jne .LminimumIndexpn
    incl %r11d
.LminimumIndexpn:
    # 左段长度 i+1，右段长度 n-i-1
    movl %ecx, %eax
    incl %eax
    movl %r11d, %edx
    addl %edx, %edx
    cmpl %eax, %edx
    jle .LminimumIndexnx
    movl %r12d, %eax
    subl %ecx, %eax
    decl %eax  # 右段长度
    movl %r10d, %edx
    subl %r11d, %edx  # 右段候选数
    addl %edx, %edx
    cmpl %eax, %edx
    jle .LminimumIndexnx
    movl %ecx, %eax
    jmp .LminimumIndexret
.LminimumIndexnx:
    incl %ecx
    jmp .LminimumIndexp
.LminimumIndexno:
    movl $-1, %eax
.LminimumIndexret:
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

