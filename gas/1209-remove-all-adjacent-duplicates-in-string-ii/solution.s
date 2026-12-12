# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1209. Remove All Adjacent Duplicates in String II
    # char* removeDuplicates(char* s, int k)
    #
    # 栈里存 (字符, 连续出现次数)。新字符与栈顶相同就累加，达到 k 就整体弹栈；
    # 最后按栈内容展开覆盖回原缓冲区。原地改写，O(n)。
    .bss
    .balign 8
rd_buf:
    .zero 100005 * 1
rd_cnt:
    .zero 100005 * 4
    .text
    .globl removeDuplicates
removeDuplicates:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    movq %rdi, %rbx  # s
    movl %esi, %ebp  # k
    leaq rd_buf(%rip), %r12
    leaq rd_cnt(%rip), %r13
    xorl %r8d, %r8d  # top
    xorl %ecx, %ecx  # i
.LremoveDuplicatesloop:
    movzbl (%rbx,%rcx,1), %eax
    testb %al, %al
    je .LremoveDuplicatesdone
    testl %r8d, %r8d
    jz .LremoveDuplicatespush
    leal -1(%r8d), %edx
    movslq %edx, %rdx
    cmpb %al, (%r12,%rdx,1)
    jne .LremoveDuplicatespush
    incl (%r13,%rdx,4)
    jmp .LremoveDuplicateschk
.LremoveDuplicatespush:
    movslq %r8d, %rdx
    movb %al, (%r12,%rdx,1)
    movl $1, (%r13,%rdx,4)
    incl %r8d
    movslq %r8d, %rdx
    decq %rdx
.LremoveDuplicateschk:
    movl (%r13,%rdx,4), %r10d
    cmpl %ebp, %r10d
    jl .LremoveDuplicatesnext
    decl %r8d
.LremoveDuplicatesnext:
    incl %ecx
    jmp .LremoveDuplicatesloop
.LremoveDuplicatesdone:
    xorl %r9d, %r9d  # 输出游标
    xorl %ecx, %ecx
.LremoveDuplicatesout:
    cmpl %r8d, %ecx
    jge .LremoveDuplicatesoutd
    movslq %ecx, %rdx
    movzbl (%r12,%rdx,1), %eax
    movl (%r13,%rdx,4), %r10d
.LremoveDuplicateso2:
    testl %r10d, %r10d
    jz .LremoveDuplicateso2d
    movslq %r9d, %r11
    movb %al, (%rbx,%r11,1)
    incl %r9d
    decl %r10d
    jmp .LremoveDuplicateso2
.LremoveDuplicateso2d:
    incl %ecx
    jmp .LremoveDuplicatesout
.LremoveDuplicatesoutd:
    movslq %r9d, %r11
    movb $0, (%rbx,%r11,1)
    movq %rbx, %rax
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

