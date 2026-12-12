# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1324. Print Words Vertically
    # char **printVertically(char *s, int *returnSize)
    # 先把句子按空格切成单词（记录指针与长度），再按列号 i 从 0 到最长单词长度-1，
    # 依次取每个单词的第 i 个字符（不足则补空格），去掉行尾空格后作为一行。
    #
    # System V AMD64 ABI: rdi = s, rsi = returnSize
    .equ MAXW, 210
    .bss
    .balign 8
pw_ptr:
    .zero 210 * 8
pw_len:
    .zero 210 * 4
pw_rows:
    .zero 210 * 8
pw_pool:
    .zero 44000 * 1
    .text
    .globl printVertically
printVertically:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # s
    movq %rsi, %r13  # returnSize
    leaq pw_ptr(%rip), %r14
    leaq pw_len(%rip), %r15
    xorl %ebp, %ebp  # 单词数
.LprintVerticallywords:
    movzbl (%r12), %eax
    testl %eax, %eax
    jz .LprintVerticallygotwords
    cmpl $32, %eax
    jne .LprintVerticallyword
    incq %r12
    jmp .LprintVerticallywords
.LprintVerticallyword:
    movslq %ebp, %rax
    movq %r12, (%r14,%rax,8)  # 单词起点
    movq %r12, %rbx
.LprintVerticallyscan:
    movzbl (%rbx), %eax
    testl %eax, %eax
    jz .LprintVerticallyscanend
    cmpl $32, %eax
    je .LprintVerticallyscanend
    incq %rbx
    jmp .LprintVerticallyscan
.LprintVerticallyscanend:
    movq %rbx, %rax
    subq %r12, %rax  # 长度
    movslq %ebp, %rcx
    movl %eax, (%r15,%rcx,4)
    movq %rbx, %r12
    incl %ebp
    jmp .LprintVerticallywords
.LprintVerticallygotwords:
    # 最长单词长度
    xorl %r8d, %r8d  # maxLen
    xorl %ecx, %ecx
.LprintVerticallymaxloop:
    cmpl %ebp, %ecx
    jge .LprintVerticallymakelines
    movslq %ecx, %rax
    movl (%r15,%rax,4), %edx
    cmpl %r8d, %edx
    jle .LprintVerticallymaxnext
    movl %edx, %r8d
.LprintVerticallymaxnext:
    incl %ecx
    jmp .LprintVerticallymaxloop
.LprintVerticallymakelines:
    movl %r8d, (%r13)  # *returnSize = maxLen
    leaq pw_pool(%rip), %r9  # 当前行缓冲
    leaq pw_rows(%rip), %r10  # 行指针数组
    xorl %ebx, %ebx  # i = 列号
.LprintVerticallycol:
    cmpl %r8d, %ebx
    jge .LprintVerticallydone
    movslq %ebx, %rax
    movq %r9, (%r10,%rax,8)  # 记录该行起点
    movq %r9, %r11  # 写入位置
    xorl %ecx, %ecx  # 单词序号
.LprintVerticallywloop:
    cmpl %ebp, %ecx
    jge .LprintVerticallywdone
    movslq %ecx, %rax
    movl (%r15,%rax,4), %edx  # 该词长度
    cmpl %edx, %ebx
    jge .LprintVerticallypad
    movq (%r14,%rax,8), %rsi
    movslq %ebx, %rdx
    movzbl (%rsi,%rdx,1), %eax
    jmp .LprintVerticallystore
.LprintVerticallypad:
    movl $32, %eax
.LprintVerticallystore:
    movb %al, (%r11)
    incq %r11
    incl %ecx
    jmp .LprintVerticallywloop
.LprintVerticallywdone:
    # 去掉行尾空格
.LprintVerticallytrim:
    cmpq %r9, %r11
    jbe .LprintVerticallytrimmed
    cmpb $32, -1(%r11)
    jne .LprintVerticallytrimmed
    decq %r11
    jmp .LprintVerticallytrim
.LprintVerticallytrimmed:
    movb $0, (%r11)
    leaq 1(%r11), %rax
    movq %rax, %r9
    incl %ebx
    jmp .LprintVerticallycol
.LprintVerticallydone:
    leaq pw_rows(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

