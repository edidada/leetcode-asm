# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1408. String Matching in an Array
    # char **stringMatching(char **words, int wordsSize, int *returnSize)
    # 双重循环：如果 words[i] 是 words[j] (j != i) 的子串就收集 words[i]。
    #
    # System V AMD64 ABI: rdi = words, esi = n, rdx = returnSize
    .bss
    .balign 8
sm_out:
    .zero 105 * 8
    .text
    .globl stringMatching
stringMatching:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # words
    movl %esi, %r13d  # n
    movq %rdx, %r14  # returnSize
    leaq sm_out(%rip), %rbx
    xorl %r15d, %r15d  # 答案个数
    xorl %ebp, %ebp  # i
.LstringMatchingouter:
    cmpl %r13d, %ebp
    jge .LstringMatchingdone
    movslq %ebp, %rax
    movq (%r12,%rax,8), %r8  # words[i]
    xorl %r9d, %r9d  # j
.LstringMatchinginner:
    cmpl %r13d, %r9d
    jge .LstringMatchingnexti
    cmpl %ebp, %r9d
    je .LstringMatchingnextj
    movslq %r9d, %rax
    movq (%r12,%rax,8), %r10  # words[j]
    # 判断 r8 是否为 r10 的子串
    xorl %ecx, %ecx  # 起点偏移
.LstringMatchingstart:
    movzbl (%r10,%rcx,1), %eax
    testl %eax, %eax  # 母串已到末尾
    jz .LstringMatchingnextj
    xorl %edx, %edx  # 比较偏移
.LstringMatchingcmpc:
    movzbl (%r8,%rdx,1), %eax
    testl %eax, %eax
    jz .LstringMatchinghit  # 子串遍历完，命中
    movzbl (%r10,%rcx,1), %r11d
    addl $0, %r11d
    # 计算 r10[rcx + rdx]，需保证不越界
    movslq %ecx, %rax
    addq %rdx, %rax
    movzbl (%r10,%rax,1), %r11d
    testl %r11d, %r11d
    jz .LstringMatchingnextj
    movzbl (%r8,%rdx,1), %eax
    cmpl %r11d, %eax
    jne .LstringMatchingnextstart
    incl %edx
    jmp .LstringMatchingcmpc
.LstringMatchingnextstart:
    incl %ecx
    jmp .LstringMatchingstart
.LstringMatchinghit:
    movslq %r15d, %rax
    movq %r8, (%rbx,%rax,8)
    incl %r15d
    jmp .LstringMatchingnexti
.LstringMatchingnextj:
    incl %r9d
    jmp .LstringMatchinginner
.LstringMatchingnexti:
    incl %ebp
    jmp .LstringMatchingouter
.LstringMatchingdone:
    movl %r15d, (%r14)
    movq %rbx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

