# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2772. Apply Operations to Make All Array Elements Equal to Zero
    # bool checkArray(int* nums, int numsSize, int k)
    #
    # 从左往右，用差分数组维护当前已被减掉的量；某位置剩余为正就必须从这里开一个长度为 k 的窗口。
    .bss
d2772:
    .zero 100005 * 4
    .text
    .globl checkArray
checkArray:
    pushq %rbx
    movq %rdi, %rbx
    movl %esi, %r8d  # n
    movl %edx, %r9d  # k
    leaq d2772(%rip), %rdi
    xorl %ecx, %ecx
.LcheckArrayz:
    cmpl %r8d, %ecx
    jge .LcheckArrayzd
    movl $0, (%rdi,%rcx,4)
    incl %ecx
    jmp .LcheckArrayz
.LcheckArrayzd:
    xorl %ecx, %ecx  # i
    xorl %r10d, %r10d  # sub
.LcheckArrayl:
    cmpl %r8d, %ecx
    jge .LcheckArrayyes
    movslq %ecx, %rax
    addl (%rdi,%rax,4), %r10d  # sub += d[i]
    movl (%rbx,%rax,4), %edx
    subl %r10d, %edx  # 剩余
    js .LcheckArrayno
    testl %edx, %edx
    jz .LcheckArraynx
    # 需要开窗口
    movl %ecx, %r11d
    addl %r9d, %r11d
    cmpl %r8d, %r11d
    jg .LcheckArrayno
    addl %edx, %r10d  # sub += v
    movslq %r11d, %r11
    subl %edx, (%rdi,%r11,4)  # d[i+k] -= v
.LcheckArraynx:
    incl %ecx
    jmp .LcheckArrayl
.LcheckArrayyes:
    movl $1, %eax
    popq %rbx
    ret
.LcheckArrayno:
    xorl %eax, %eax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

