# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1002. Find Common Characters
    # char **commonChars(char **words, int wordsSize, int *returnSize)
    # 对每个字母取所有单词中出现次数的最小值，再按次数展开成单字符字符串数组。
    #
    # System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = returnSize
    .bss
    .balign 8
cc_min:
    .zero 26 * 4
cc_cnt:
    .zero 26 * 4
cc_chars:
    .zero 52 * 1
cc_ptrs:
    .zero 26 * 8
    .text
    .globl commonChars
commonChars:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # words
    movl %esi, %r13d  # n
    movq %rdx, %r14  # returnSize
    leaq cc_min(%rip), %rbx
    xorl %ecx, %ecx
.LcommonCharsinitmin:
    cmpl $26, %ecx
    jge .LcommonCharswordloop
    movslq %ecx, %rax
    movl $100, (%rbx,%rax,4)
    incl %ecx
    jmp .LcommonCharsinitmin
.LcommonCharswordloop:
    xorl %r15d, %r15d  # 单词下标
.LcommonCharseachword:
    cmpl %r13d, %r15d
    jge .LcommonCharsbuild
    leaq cc_cnt(%rip), %rdi
    xorl %ecx, %ecx
.LcommonCharszerocnt:
    cmpl $26, %ecx
    jge .LcommonCharscount
    movslq %ecx, %rax
    movl $0, (%rdi,%rax,4)
    incl %ecx
    jmp .LcommonCharszerocnt
.LcommonCharscount:
    movslq %r15d, %rax
    movq (%r12,%rax,8), %rsi
    xorl %ecx, %ecx
.LcommonCharscountloop:
    movzbl (%rsi,%rcx,1), %eax
    testl %eax, %eax
    jz .LcommonCharsmerge
    subl $97, %eax
    movslq %eax, %rdx
    incl (%rdi,%rdx,4)
    incl %ecx
    jmp .LcommonCharscountloop
.LcommonCharsmerge:
    xorl %ecx, %ecx
.LcommonCharsmergeloop:
    cmpl $26, %ecx
    jge .LcommonCharsnextword
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    cmpl (%rbx,%rax,4), %edx
    jge .LcommonCharsmergenext
    movl %edx, (%rbx,%rax,4)
.LcommonCharsmergenext:
    incl %ecx
    jmp .LcommonCharsmergeloop
.LcommonCharsnextword:
    incl %r15d
    jmp .LcommonCharseachword
.LcommonCharsbuild:
    leaq cc_chars(%rip), %rsi
    leaq cc_ptrs(%rip), %rdi
    xorl %r8d, %r8d  # 结果个数
    xorl %ecx, %ecx
.LcommonCharsbuildloop:
    cmpl $26, %ecx
    jge .LcommonCharsdone
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    testl %edx, %edx
    jle .LcommonCharsbuildnext
    movl %edx, %r9d
.LcommonCharsexpand:
    movslq %r8d, %rax
    leaq (%rsi,%rax,2), %r10
    movslq %ecx, %r11
    addl $97, %r11d
    movb %r11b, (%r10)
    movb $0, 1(%r10)
    movq %r10, (%rdi,%rax,8)
    incl %r8d
    decl %r9d
    jnz .LcommonCharsexpand
.LcommonCharsbuildnext:
    incl %ecx
    jmp .LcommonCharsbuildloop
.LcommonCharsdone:
    movl %r8d, (%r14)
    movq %rdi, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

