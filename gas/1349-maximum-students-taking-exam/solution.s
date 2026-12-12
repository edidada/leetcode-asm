# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1349. Maximum Students Taking Exam
    # int maxStudents(char** seats, int seatsSize, int* seatsColSize)
    #
    # 按行做状压 DP：每行选一个「没有左右相邻」的座位集合，
    # 且与上一行不能有左上/右上对角相邻。
    .bss
    .balign 16
dp49:
    .zero 256 * 4
nd49:
    .zero 256 * 4
vl49:
    .zero 256 * 4
    .text
    .globl maxStudents
maxStudents:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx  # seats
    movl %esi, %r12d  # rows
    movl (%rdx), %r13d  # cols
    movl $1, %eax
    movl %r13d, %ecx
    shll %cl, %eax
    movl %eax, (%rsp)  # 状态总数
    # 合法单行集合（无相邻 1）
    leaq vl49(%rip), %r14
    xorl %r8d, %r8d  # 计数
    xorl %ecx, %ecx
.LmaxStudentsv:
    cmpl (%rsp), %ecx
    jge .LmaxStudentsvd
    movl %ecx, %eax
    movl %eax, %edx
    shrl $1, %edx
    testl %edx, %eax
    jnz .LmaxStudentsvn
    movl %eax, (%r14,%r8,4)
    incl %r8d
.LmaxStudentsvn:
    incl %ecx
    jmp .LmaxStudentsv
.LmaxStudentsvd:
    movl %r8d, 8(%rsp)  # 合法集合个数
    leaq dp49(%rip), %rdi
    movl $256, %ecx
    movl $-1, %eax
    rep stosl
    movl $0, dp49(%rip)  # 第 0 行之前：上一行为空
    xorl %r15d, %r15d  # 行号
.LmaxStudentsrl:
    cmpl %r12d, %r15d
    jge .LmaxStudentsfin
    # 本行可用位
    xorl %r9d, %r9d  # avail
    movq (%rbx,%r15,8), %rax
    xorl %ecx, %ecx
.LmaxStudentsav:
    cmpl %r13d, %ecx
    jge .LmaxStudentsavd
    cmpb $46, (%rax,%rcx,1)
    jne .LmaxStudentsavn
    btsl %ecx, %r9d
.LmaxStudentsavn:
    incl %ecx
    jmp .LmaxStudentsav
.LmaxStudentsavd:
    movl %r9d, 16(%rsp)
    leaq nd49(%rip), %rdi
    movl $256, %ecx
    movl $-1, %eax
    rep stosl
    xorl %r8d, %r8d  # 合法集合下标
.LmaxStudentscl:
    cmpl 8(%rsp), %r8d
    jge .LmaxStudentscld
    leaq vl49(%rip), %r14
    movl (%r14,%r8,4), %r10d  # cur
    movl 16(%rsp), %eax
    notl %eax
    andl %r10d, %eax
    testl %eax, %eax
    jnz .LmaxStudentscln  # 有坐到坏椅子
    movl $-1, %r11d  # best
    xorl %ecx, %ecx
.LmaxStudentspl:
    cmpl 8(%rsp), %ecx
    jge .LmaxStudentspld
    leaq vl49(%rip), %r14
    movl (%r14,%rcx,4), %edx  # prev
    leaq dp49(%rip), %r14
    movl (%r14,%rdx,4), %eax
    cmpl $0, %eax
    jl .LmaxStudentspln
    # prev<<1 & cur
    movl %edx, %edi
    shll $1, %edi
    testl %r10d, %edi
    jnz .LmaxStudentspln
    movl %edx, %edi
    shrl $1, %edi
    testl %r10d, %edi
    jnz .LmaxStudentspln
    cmpl %r11d, %eax
    jle .LmaxStudentspln
    movl %eax, %r11d
.LmaxStudentspln:
    incl %ecx
    jmp .LmaxStudentspl
.LmaxStudentspld:
    testl %r11d, %r11d
    js .LmaxStudentscln
    # 加上 cur 的 1 的个数
    movl %r10d, %edx
    xorl %esi, %esi
.LmaxStudentspc:
    testl %edx, %edx
    jz .LmaxStudentspcd
    movl %edx, %eax
    andl $1, %eax
    addl %eax, %esi
    shrl $1, %edx
    jmp .LmaxStudentspc
.LmaxStudentspcd:
    addl %esi, %r11d
    leaq nd49(%rip), %r14
    movslq %r10d, %rax
    movl %r11d, (%r14,%rax,4)
.LmaxStudentscln:
    incl %r8d
    jmp .LmaxStudentscl
.LmaxStudentscld:
    leaq nd49(%rip), %rsi
    leaq dp49(%rip), %rdi
    movl $256, %ecx
    rep movsl
    incl %r15d
    jmp .LmaxStudentsrl
.LmaxStudentsfin:
    leaq dp49(%rip), %r14
    xorl %eax, %eax
    xorl %ecx, %ecx
.LmaxStudentsmx:
    cmpl $256, %ecx
    jge .LmaxStudentsret
    movl (%r14,%rcx,4), %edx
    cmpl %eax, %edx
    jle .LmaxStudentsmxn
    movl %edx, %eax
.LmaxStudentsmxn:
    incl %ecx
    jmp .LmaxStudentsmx
.LmaxStudentsret:
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

