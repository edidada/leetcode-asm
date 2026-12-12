# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2194. Cells in a Range on an Excel Sheet
    # char **cellsInRange(char *s, int *returnSize)
    # 解析 "<col1><row1>:<col2><row2>"，按列优先、行次之的顺序枚举单元格，拼成 "<col><row>"。
    #
    # System V AMD64 ABI: rdi = s, rsi = returnSize
    .bss
    .balign 8
cr_pool:
    .zero 4000 * 1
cr_ptrs:
    .zero 400 * 8
    .text
    .globl cellsInRange
cellsInRange:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # s
    movq %rsi, %r13  # returnSize
    leaq cr_pool(%rip), %rbx  # 每个单元格固定占 8 字节
    movzbl (%r12), %r14d  # col1 的 ASCII
    # 解析 row1
    leaq 1(%r12), %rsi
    xorl %ebp, %ebp
.LcellsInRanger1:
    movzbl (%rsi), %eax
    subl $48, %eax
    cmpl $9, %eax
    ja .LcellsInRanger1done
    imull $10, %ebp, %ebp
    addl %eax, %ebp
    incq %rsi
    jmp .LcellsInRanger1
.LcellsInRanger1done:
    incq %rsi  # 跳过 ':'
    movzbl (%rsi), %r15d  # col2
    incq %rsi
    xorl %r8d, %r8d  # row2
.LcellsInRanger2:
    movzbl (%rsi), %eax
    subl $48, %eax
    cmpl $9, %eax
    ja .LcellsInRanger2done
    imull $10, %r8d, %r8d
    addl %eax, %r8d
    incq %rsi
    jmp .LcellsInRanger2
.LcellsInRanger2done:
    xorl %r10d, %r10d  # 输出个数
    movl %r14d, %ecx  # 当前列
.LcellsInRangecolloop:
    cmpl %r15d, %ecx
    jg .LcellsInRangedone
    movl %ebp, %r9d  # 当前行
.LcellsInRangerowloop:
    cmpl %r8d, %r9d
    jg .LcellsInRangenextcol
    movb %cl, (%rbx)  # 列字母
    movl %r9d, %eax  # 行号
    leaq 5(%rbx), %rsi
    movb $0, (%rsi)
    movl $10, %edi
    cmpl $0, %eax
    jne .LcellsInRangedigits
    decq %rsi
    movb $48, (%rsi)
    jmp .LcellsInRangerevdone
.LcellsInRangedigits:
    xorl %edx, %edx
    divl %edi
    addb $48, %dl
    decq %rsi
    movb %dl, (%rsi)
    testl %eax, %eax
    jnz .LcellsInRangedigits
.LcellsInRangerevdone:
    # 数字串平移到 [rbx+1]
    leaq 1(%rbx), %rdi
.LcellsInRangecopy:
    movb (%rsi), %al
    movb %al, (%rdi)
    incq %rsi
    incq %rdi
    testb %al, %al
    jz .LcellsInRangecopydone
    jmp .LcellsInRangecopy
.LcellsInRangecopydone:
    leaq cr_ptrs(%rip), %rsi
    movslq %r10d, %rax
    movq %rbx, (%rsi,%rax,8)
    incl %r10d
    addq $8, %rbx
    incl %r9d
    jmp .LcellsInRangerowloop
.LcellsInRangenextcol:
    incl %ecx
    jmp .LcellsInRangecolloop
.LcellsInRangedone:
    movl %r10d, (%r13)
    leaq cr_ptrs(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

