# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 937. Reorder Data in Log Files
    # char** reorderLogFiles(char** logs, int logsSize, int* returnSize)
    #
    # 字母日志按「内容、标识符」排序放前面，数字日志按原顺序放后面。
    .equ MAXL, 512
    .bss
    .balign 8
out:
    .zero 512 * 8
digs:
    .zero 512 * 8
    .text
    # 比较两条字母日志：rdi=a, rsi=b，返回 eax = -1/0/1
cmp_log:
    xorl %ecx, %ecx
.LreorderLogFilessa:
    cmpb $32, (%rdi,%rcx,1)
    je .LreorderLogFilessad
    incl %ecx
    jmp .LreorderLogFilessa
.LreorderLogFilessad:
    incl %ecx  # 指向 a 的内容首字符
    xorl %edx, %edx
.LreorderLogFilessb:
    cmpb $32, (%rsi,%rdx,1)
    je .LreorderLogFilessbd
    incl %edx
    jmp .LreorderLogFilessb
.LreorderLogFilessbd:
    incl %edx  # 指向 b 的内容首字符
.LreorderLogFilescmpc:
    movb (%rdi,%rcx,1), %al
    cmpb (%rsi,%rdx,1), %al
    jb .LreorderLogFilesless
    ja .LreorderLogFilesgreater
    testb %al, %al
    jz .LreorderLogFileseqc
    incl %ecx
    incl %edx
    jmp .LreorderLogFilescmpc
.LreorderLogFileseqc:
    xorl %ecx, %ecx
    xorl %edx, %edx
.LreorderLogFilesid:
    movb (%rdi,%rcx,1), %al
    cmpb (%rsi,%rdx,1), %al
    jb .LreorderLogFilesless
    ja .LreorderLogFilesgreater
    cmpb $32, %al
    je .LreorderLogFileseq
    incl %ecx
    incl %edx
    jmp .LreorderLogFilesid
.LreorderLogFileseq:
    xorl %eax, %eax
    ret
.LreorderLogFilesless:
    movl $-1, %eax
    ret
.LreorderLogFilesgreater:
    movl $1, %eax
    ret
    .globl reorderLogFiles
reorderLogFiles:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx  # logs
    movl %esi, %r12d
    movq %rdx, %r13  # returnSize
    leaq out(%rip), %rbp
    leaq digs(%rip), %r15
    xorl %r14d, %r14d  # 字母日志数
    xorl %r9d, %r9d  # 数字日志数
    xorl %r8d, %r8d  # i
.LreorderLogFilesclassify:
    cmpl %r12d, %r8d
    jge .LreorderLogFilescd
    movslq %r8d, %rcx
    movq (%rbx,%rcx,8), %rsi
    xorl %ecx, %ecx
.LreorderLogFilesfs:
    cmpb $32, (%rsi,%rcx,1)
    je .LreorderLogFilesfsd
    incl %ecx
    jmp .LreorderLogFilesfs
.LreorderLogFilesfsd:
    movb 1(%rsi,%rcx,1), %al
    cmpb $48, %al
    jb .LreorderLogFilesletter
    cmpb $57, %al
    jbe .LreorderLogFilesdigit
.LreorderLogFilesletter:
    movslq %r14d, %rcx
    movq %rsi, (%rbp,%rcx,8)
    incl %r14d
    jmp .LreorderLogFilesnext
.LreorderLogFilesdigit:
    movslq %r9d, %rcx
    movq %rsi, (%r15,%rcx,8)
    incl %r9d
.LreorderLogFilesnext:
    incl %r8d
    jmp .LreorderLogFilesclassify
.LreorderLogFilescd:
    movl %r9d, (%rsp)  # 保存数字日志数
    # 选择排序 out[0..r14)
    xorl %r8d, %r8d  # i
.LreorderLogFilesoi:
    movl %r14d, %eax
    decl %eax
    cmpl %eax, %r8d
    jge .LreorderLogFilesoid
    movl %r8d, %r9d  # 最小下标
    movl %r8d, %r10d
    incl %r10d
.LreorderLogFilesoj:
    cmpl %r14d, %r10d
    jge .LreorderLogFilesojd
    movslq %r9d, %rax
    movq (%rbp,%rax,8), %rdi
    movslq %r10d, %rax
    movq (%rbp,%rax,8), %rsi
    call cmp_log
    testl %eax, %eax
    jle .LreorderLogFilesojn
    movl %r10d, %r9d
.LreorderLogFilesojn:
    incl %r10d
    jmp .LreorderLogFilesoj
.LreorderLogFilesojd:
    cmpl %r8d, %r9d
    je .LreorderLogFilesosk
    movslq %r8d, %rax
    movq (%rbp,%rax,8), %rdi
    movslq %r9d, %rax
    movq (%rbp,%rax,8), %rsi
    movslq %r8d, %rax
    movq %rsi, (%rbp,%rax,8)
    movslq %r9d, %rax
    movq %rdi, (%rbp,%rax,8)
.LreorderLogFilesosk:
    incl %r8d
    jmp .LreorderLogFilesoi
.LreorderLogFilesoid:
    movl (%rsp), %r9d
    # 追加数字日志
    xorl %r8d, %r8d
.LreorderLogFilesap:
    cmpl %r9d, %r8d
    jge .LreorderLogFilesapd
    movslq %r8d, %rcx
    movq (%r15,%rcx,8), %rsi
    movl %r14d, %eax
    addl %r8d, %eax
    movslq %eax, %rax
    movq %rsi, (%rbp,%rax,8)
    incl %r8d
    jmp .LreorderLogFilesap
.LreorderLogFilesapd:
    movl %r12d, (%r13)
    movq %rbp, %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

