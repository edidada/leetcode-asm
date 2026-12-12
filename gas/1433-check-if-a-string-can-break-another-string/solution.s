# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1433. Check If a String Can Break Another String
    # bool checkIfCanBreak(char* s1, char* s2)
    #
    # 计数排序后比较前缀和：s1 能"打碎" s2 当且仅当对每个字符阈值，
    # s1 中 <= 该阈值的字符数不多于 s2。两个方向都试一次。
    .bss
c133:
    .zero 26 * 4
c233:
    .zero 26 * 4
    .text
    .globl checkIfCanBreak
checkIfCanBreak:
    pushq %rbx
    pushq %r12
    pushq %r13
    movq %rdi, %rbx
    movq %rsi, %r12
    leaq c133(%rip), %rdi
    xorl %eax, %eax
    movl $26, %ecx
    rep stosl
    leaq c233(%rip), %rdi
    movl $26, %ecx
    rep stosl
    leaq c133(%rip), %r9
    leaq c233(%rip), %r10
    xorl %ecx, %ecx
.LcheckIfCanBreaka1:
    movzbl (%rbx,%rcx,1), %eax
    testl %eax, %eax
    jz .LcheckIfCanBreaka1d
    subl $97, %eax
    movslq %eax, %rdx
    incl (%r9,%rdx,4)
    incl %ecx
    jmp .LcheckIfCanBreaka1
.LcheckIfCanBreaka1d:
    xorl %ecx, %ecx
.LcheckIfCanBreaka2:
    movzbl (%r12,%rcx,1), %eax
    testl %eax, %eax
    jz .LcheckIfCanBreaka2d
    subl $97, %eax
    movslq %eax, %rdx
    incl (%r10,%rdx,4)
    incl %ecx
    jmp .LcheckIfCanBreaka2
.LcheckIfCanBreaka2d:
    xorl %r11d, %r11d  # acc1
    xorl %r13d, %r13d  # acc2
    xorl %ecx, %ecx
.LcheckIfCanBreakacc:
    cmpl $26, %ecx
    jge .LcheckIfCanBreakaccd
    movslq %ecx, %rax
    addl (%r9,%rax,4), %r11d
    addl (%r10,%rax,4), %r13d
    movl %r11d, (%r9,%rax,4)
    movl %r13d, (%r10,%rax,4)
    incl %ecx
    jmp .LcheckIfCanBreakacc
.LcheckIfCanBreakaccd:
    movl $1, %r13d
    xorl %ecx, %ecx
.LcheckIfCanBreakca:
    cmpl $26, %ecx
    jge .LcheckIfCanBreakcad
    movslq %ecx, %rax
    movl (%r9,%rax,4), %edx
    cmpl (%r10,%rax,4), %edx
    jle .LcheckIfCanBreakcan
    xorl %r13d, %r13d
.LcheckIfCanBreakcan:
    incl %ecx
    jmp .LcheckIfCanBreakca
.LcheckIfCanBreakcad:
    testl %r13d, %r13d
    jnz .LcheckIfCanBreaktrue
    movl $1, %r13d
    xorl %ecx, %ecx
.LcheckIfCanBreakcb:
    cmpl $26, %ecx
    jge .LcheckIfCanBreakcbd
    movslq %ecx, %rax
    movl (%r10,%rax,4), %edx
    cmpl (%r9,%rax,4), %edx
    jle .LcheckIfCanBreakcbn
    xorl %r13d, %r13d
.LcheckIfCanBreakcbn:
    incl %ecx
    jmp .LcheckIfCanBreakcb
.LcheckIfCanBreakcbd:
    testl %r13d, %r13d
    jnz .LcheckIfCanBreaktrue
    xorl %eax, %eax
    jmp .LcheckIfCanBreakret
.LcheckIfCanBreaktrue:
    movl $1, %eax
.LcheckIfCanBreakret:
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

