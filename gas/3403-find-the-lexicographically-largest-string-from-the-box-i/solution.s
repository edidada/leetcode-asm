# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3403. Find the Lexicographically Largest String From the Box I
    # char *answerString(char *word, int numFriends)
    # 切出的一段若从下标 i 开始，最多能取 n - (numFriends - 1) 个字符
    # （要给其余 numFriends-1 段各留至少 1 个字符），即
    #   len = min(n - i, n - numFriends + 1)。
    # 枚举所有起点，取字典序最大的候选；公共前缀相同时更长的更大。
    #
    # System V AMD64 ABI: rdi = word, esi = numFriends
    .bss
as_buf:
    .zero 10005 * 1
    .text
    .globl answerString
answerString:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r15  # word
    xorl %eax, %eax
.LanswerStringslen:
    cmpb $0, (%r15,%rax,1)
    je .LanswerStringslen_done
    incl %eax
    jmp .LanswerStringslen
.LanswerStringslen_done:
    movl %eax, %r12d  # n
    cmpl $1, %esi
    jg .LanswerStringgeneral
    movq %r15, %rax
    jmp .LanswerStringout
.LanswerStringgeneral:
    movl %r12d, %r13d
    subl %esi, %r13d
    incl %r13d  # L = n - numFriends + 1
    xorl %ebx, %ebx  # best 起点
    movl %r13d, %r14d  # best 长度
    movl $1, %ebp  # 候选起点
.LanswerStringcand_loop:
    cmpl %r12d, %ebp
    jge .LanswerStringcopy
    movl %r12d, %r9d
    subl %ebp, %r9d  # n - i
    cmpl %r13d, %r9d
    jle .LanswerStringlen_ready
    movl %r13d, %r9d  # len = min(n - i, L)
.LanswerStringlen_ready:
    movl %r14d, %r11d
    cmpl %r11d, %r9d
    jle .LanswerStringcmp_len
    movl %r9d, %r11d  # 比较长度 = min(len, best_len)
.LanswerStringcmp_len:
    xorl %ecx, %ecx
.LanswerStringcmp_loop:
    cmpl %r11d, %ecx
    jge .LanswerStringprefix_equal
    leal (%rbx,%rcx,1), %eax
    movzbl (%r15,%rax,1), %edx  # best 的字符
    leal (%rbp,%rcx,1), %eax
    movzbl (%r15,%rax,1), %eax  # 候选的字符
    cmpl %edx, %eax
    jg .LanswerStringbetter
    jl .LanswerStringnext_cand
    incl %ecx
    jmp .LanswerStringcmp_loop
.LanswerStringprefix_equal:
    cmpl %r14d, %r9d
    jle .LanswerStringnext_cand  # 公共前缀相同，候选不比 best 长
.LanswerStringbetter:
    movl %ebp, %ebx
    movl %r9d, %r14d
.LanswerStringnext_cand:
    incl %ebp
    jmp .LanswerStringcand_loop
.LanswerStringcopy:
    leaq as_buf(%rip), %rdx
    xorl %ecx, %ecx
.LanswerStringcopy_loop:
    cmpl %r14d, %ecx
    jge .LanswerStringcopy_done
    leal (%rbx,%rcx,1), %eax
    movzbl (%r15,%rax,1), %eax
    movb %al, (%rdx,%rcx,1)
    incl %ecx
    jmp .LanswerStringcopy_loop
.LanswerStringcopy_done:
    movb $0, (%rdx,%r14,1)
    movq %rdx, %rax
.LanswerStringout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

