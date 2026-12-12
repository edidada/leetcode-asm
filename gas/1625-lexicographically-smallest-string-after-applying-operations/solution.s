# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1625. Lexicographically Smallest String After Applying Operations
    # char* findLexSmallestString(char* s, int a, int b)
    #
    # BFS 枚举所有可达字符串（状态数不超过 n*10），取字典序最小。
    .bss
buf25:
    .zero 104*1100 * 1
q25:
    .zero 1100 * 4
tmp25:
    .zero 128 * 1
    .text
    .globl findLexSmallestString
findLexSmallestString:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %r12  # s
    movl %esi, %r13d  # a
    movl %edx, %r14d  # b
    # n = strlen(s)
    xorl %ecx, %ecx
.LfindLexSmallestStringst:
    movslq %ecx, %rax
    cmpb $0, (%r12,%rax,1)
    je .LfindLexSmallestStringstd
    incl %ecx
    jmp .LfindLexSmallestStringst
.LfindLexSmallestStringstd:
    movl %ecx, %r15d  # n
    # 拷贝首字符串
    leaq buf25(%rip), %rbx
    xorl %edx, %edx
.LfindLexSmallestStringcp:
    cmpl %r15d, %edx
    jg .LfindLexSmallestStringcpd
    movslq %edx, %rax
    movzbl (%r12,%rax,1), %ecx
    movb %cl, (%rbx,%rax,1)
    incl %edx
    jmp .LfindLexSmallestStringcp
.LfindLexSmallestStringcpd:
    leaq q25(%rip), %r8
    movl $0, (%r8)
    movl $1, %ebp  # 队尾（下一个空位）
    xorl %r9d, %r9d  # 队头
    movl $1, %r10d  # 已存状态数
.LfindLexSmallestStringbfs:
    cmpl %ebp, %r9d
    jge .LfindLexSmallestStringbfsd
    # 当前状态地址
    movl %r9d, %eax
    imull $104, %eax, %eax
    leaq (%rbx,%rax,1), %r11
    incl %r9d
    # 旋转：新 p 位取旧 (p - b + n) mod n
    leaq tmp25(%rip), %rdi
    xorl %ecx, %ecx
.LfindLexSmallestStringrot:
    cmpl %r15d, %ecx
    jge .LfindLexSmallestStringrotd
    movl %ecx, %eax
    subl %r14d, %eax
    addl %r15d, %eax
.LfindLexSmallestStringrn:
    cmpl %r15d, %eax
    jl .LfindLexSmallestStringrn2
    subl %r15d, %eax
    jmp .LfindLexSmallestStringrn
.LfindLexSmallestStringrn2:
    cmpl $0, %eax
    jge .LfindLexSmallestStringrn3
    addl %r15d, %eax
.LfindLexSmallestStringrn3:
    cdqe 
    movzbl (%r11,%rax,1), %edx
    movslq %ecx, %rax
    movb %dl, (%rdi,%rax,1)
    incl %ecx
    jmp .LfindLexSmallestStringrot
.LfindLexSmallestStringrotd:
    movslq %r15d, %rax
    movb $0, (%rdi,%rax,1)
    call push25
    # 加 a 到奇数位
    leaq tmp25(%rip), %rdi
    xorl %ecx, %ecx
.LfindLexSmallestStringaddl:
    cmpl %r15d, %ecx
    jge .LfindLexSmallestStringaddd
    movslq %ecx, %rax
    movzbl (%r11,%rax,1), %edx
    testl $1, %ecx
    jz .LfindLexSmallestStringput
    subl $48, %edx
    addl %r13d, %edx
.LfindLexSmallestStringmod10:
    cmpl $10, %edx
    jl .LfindLexSmallestStringmodd
    subl $10, %edx
    jmp .LfindLexSmallestStringmod10
.LfindLexSmallestStringmodd:
    addl $48, %edx
.LfindLexSmallestStringput:
    movb %dl, (%rdi,%rax,1)
    incl %ecx
    jmp .LfindLexSmallestStringaddl
.LfindLexSmallestStringaddd:
    movslq %r15d, %rax
    movb $0, (%rdi,%rax,1)
    call push25
    jmp .LfindLexSmallestStringbfs
.LfindLexSmallestStringbfsd:
    # 取字典序最小
    xorl %r9d, %r9d  # 最优下标
    movl $1, %ecx
.LfindLexSmallestStringmin:
    cmpl %ebp, %ecx
    jge .LfindLexSmallestStringmind
    # 比较 buf[ecx] < buf[r9]
    movl %ecx, %eax
    imull $104, %eax, %eax
    leaq (%rbx,%rax,1), %r11
    movl %r9d, %eax
    imull $104, %eax, %eax
    leaq (%rbx,%rax,1), %rdi
    xorl %edx, %edx
.LfindLexSmallestStringcmp:
    movslq %edx, %rax
    movzbl (%r11,%rax,1), %r8d
    movzbl (%rdi,%rax,1), %eax
    cmpl %eax, %r8d
    jb .LfindLexSmallestStringtake
    ja .LfindLexSmallestStringcmpn
    testl %r8d, %r8d
    jz .LfindLexSmallestStringcmpn
    incl %edx
    jmp .LfindLexSmallestStringcmp
.LfindLexSmallestStringtake:
    movl %ecx, %r9d
.LfindLexSmallestStringcmpn:
    incl %ecx
    jmp .LfindLexSmallestStringmin
.LfindLexSmallestStringmind:
    movl %r9d, %eax
    imull $104, %eax, %eax
    leaq (%rbx,%rax,1), %rax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # rdi 指向候选串（已含结尾 0）；若新串则入队
    # 依赖：rbx=buf 基址，ebp=队尾，r10d=状态数，r15d=n
push25:
    pushq %rcx
    pushq %rdx
    pushq %rsi
    pushq %r8
    pushq %r9
    xorl %ecx, %ecx
.Lpush25scan:
    cmpl %r10d, %ecx
    jge .Lpush25new
    movl %ecx, %eax
    imull $104, %eax, %eax
    leaq (%rbx,%rax,1), %rsi
    xorl %edx, %edx
.Lpush25eq:
    movslq %edx, %rax
    movzbl (%rsi,%rax,1), %r8d
    movzbl (%rdi,%rax,1), %r9d
    cmpl %r9d, %r8d
    jne .Lpush25neq
    testl %r8d, %r8d
    jz .Lpush25found
    incl %edx
    jmp .Lpush25eq
.Lpush25neq:
    incl %ecx
    jmp .Lpush25scan
.Lpush25found:
    popq %r9
    popq %r8
    popq %rsi
    popq %rdx
    popq %rcx
    ret
.Lpush25new:
    cmpl $1050, %r10d
    jge .Lpush25found
    movl %ebp, %eax
    imull $104, %eax, %eax
    leaq (%rbx,%rax,1), %rsi
    xorl %edx, %edx
.Lpush25cpy:
    movslq %edx, %rax
    movzbl (%rdi,%rax,1), %r8d
    movb %r8b, (%rsi,%rax,1)
    testl %r8d, %r8d
    jz .Lpush25cpyd
    incl %edx
    jmp .Lpush25cpy
.Lpush25cpyd:
    leaq q25(%rip), %r8
    movslq %ebp, %rax
    movl %eax, (%r8,%rax,4)
    incl %ebp
    incl %r10d
    jmp .Lpush25found
    .section .note.GNU-stack,"",@progbits

