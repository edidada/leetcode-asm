# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2788. Split Strings by Separator
    # char **splitWordsBySeparator(char **words, int wordsSize, char separator, int *returnSize)
    # 逐个字符串按分隔符切开，跳过空片段，把每个片段拷进静态字符池后收集指针。
    #
    # System V AMD64 ABI: rdi = words, esi = wordsSize, dl = separator, rcx = returnSize
    .bss
    .balign 8
sw_pool:
    .zero 40000 * 1
sw_ptrs:
    .zero 4000 * 8
    .text
    .globl splitWordsBySeparator
splitWordsBySeparator:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # words
    movl %esi, %r13d  # n
    movzbl %dl, %r14d  # separator
    movq %rcx, %r15  # returnSize
    leaq sw_pool(%rip), %rbp  # 字符池游标
    leaq sw_ptrs(%rip), %rbx  # 指针数组
    xorl %r11d, %r11d  # 片段个数
    xorl %r10d, %r10d  # 词下标
.LsplitWordsBySeparatorword:
    cmpl %r13d, %r10d
    jge .LsplitWordsBySeparatordone
    movslq %r10d, %rax
    movq (%r12,%rax,8), %rsi  # 当前词
    xorl %ecx, %ecx  # 片段起点
    xorl %edx, %edx  # 扫描位置
.LsplitWordsBySeparatorchar:
    movzbl (%rsi,%rdx,1), %eax
    testl %eax, %eax
    jz .LsplitWordsBySeparatorflush_end
    cmpl %r14d, %eax
    jne .LsplitWordsBySeparatoradvance
    # 遇到分隔符：输出 [rcx, rdx) 片段
    cmpl %ecx, %edx
    jle .LsplitWordsBySeparatorskipempty
    call emit
.LsplitWordsBySeparatorskipempty:
    leal 1(%edx), %ecx
.LsplitWordsBySeparatoradvance:
    incl %edx
    jmp .LsplitWordsBySeparatorchar
.LsplitWordsBySeparatorflush_end:
    cmpl %ecx, %edx
    jle .LsplitWordsBySeparatornextword
    call emit
.LsplitWordsBySeparatornextword:
    incl %r10d
    jmp .LsplitWordsBySeparatorword
.LsplitWordsBySeparatordone:
    movl %r11d, (%r15)
    movq %rbx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # 把 [rcx, rdx) 拷到字符池：rsi 是源串，r11d 是已有片段数
emit:
    movslq %r11d, %rax
    movq %rbp, (%rbx,%rax,8)  # 记录片段起点
    incl %r11d
    movl %ecx, %r8d  # 源偏移
.Lemitcopy:
    cmpl %edx, %r8d
    jge .Lemittail
    movslq %r8d, %rax
    movzbl (%rsi,%rax,1), %r9d
    movb %r9b, (%rbp)
    incq %rbp
    incl %r8d
    jmp .Lemitcopy
.Lemittail:
    movb $0, (%rbp)
    incq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

