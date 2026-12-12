# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1861. Rotating the Box
    # char** rotateTheBox(char** box, int boxSize, int* boxColSize, int* returnSize, int** returnColumnSizes)
    #
    # 每列模拟石头下落（遇 '*' 停住），再整体顺时针旋转 90 度。
    .bss
buf61:
    .zero 500*502 * 1
col61:
    .zero 500 * 1
siz61:
    .zero 500 * 4
ptr61:
    .zero 500 * 8
    .text
    .globl rotateTheBox
rotateTheBox:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # box
    movl %esi, %r12d  # m = 行
    movl (%rdx), %eax  # n = 列
    movl %eax, %r13d
    movq %rcx, %r14  # returnSize
    movq %r8, %r15  # returnColumnSizes
    movl %r13d, (%r14)  # 新行数 = n
    leaq siz61(%rip), %rax
    movq %rax, (%r15)
    xorl %ecx, %ecx
.LrotateTheBoxcs:
    cmpl %r13d, %ecx
    jge .LrotateTheBoxcsd
    movslq %ecx, %rdx
    movl %r12d, (%rax,%rdx,4)  # 新列数 = m
    incl %ecx
    jmp .LrotateTheBoxcs
.LrotateTheBoxcsd:
    # 清空输出（按 m+1 跨度，末位放 NUL）
    leaq buf61(%rip), %r8
    movl %r13d, %eax
    movl %r12d, %ecx
    incl %ecx
    imull %ecx, %eax
    movl %eax, %r9d
    xorl %ecx, %ecx
.LrotateTheBoxini:
    cmpl %r9d, %ecx
    jge .LrotateTheBoxinid
    movslq %ecx, %rdx
    movb $46, (%r8,%rdx,1)
    incl %ecx
    jmp .LrotateTheBoxini
.LrotateTheBoxinid:
    xorl %ecx, %ecx  # 列号 c
.LrotateTheBoxcol:
    cmpl %r13d, %ecx
    jge .LrotateTheBoxcold
    # 清空临时列
    leaq col61(%rip), %r9
    xorl %edx, %edx
.LrotateTheBoxcc:
    cmpl %r12d, %edx
    jge .LrotateTheBoxccd
    movslq %edx, %rax
    movb $46, (%r9,%rax,1)
    incl %edx
    jmp .LrotateTheBoxcc
.LrotateTheBoxccd:
    # 从下往上模拟：p 指向当前可放石头的行
    movl %r12d, %r10d
    decl %r10d  # p = m-1
    movl %r12d, %edx
    decl %edx  # r = m-1
.LrotateTheBoxsc:
    testl %edx, %edx
    js .LrotateTheBoxscd
    movslq %edx, %rax
    movq (%rbx,%rax,8), %r11  # 行指针
    movslq %ecx, %rax
    movzbl (%r11,%rax,1), %r8d  # box[r][c]
    cmpl $35, %r8d
    jne .LrotateTheBoxnotstone
    movslq %r10d, %rax
    movb $35, (%r9,%rax,1)
    decl %r10d
    jmp .LrotateTheBoxnextr
.LrotateTheBoxnotstone:
    cmpl $42, %r8d
    jne .LrotateTheBoxnextr
    movslq %edx, %rax
    movb $42, (%r9,%rax,1)
    movl %edx, %r10d
    decl %r10d
.LrotateTheBoxnextr:
    decl %edx
    jmp .LrotateTheBoxsc
.LrotateTheBoxscd:
    # 旋转写入：out[c][m-1-r] = colbuf[r]
    leaq buf61(%rip), %r8
    movl %ecx, %eax
    movl %r12d, %edx
    incl %edx
    imull %edx, %eax
    cdqe 
    leaq (%r8,%rax,1), %r11  # 输出行 c 的起点
    xorl %edx, %edx
.LrotateTheBoxwr:
    cmpl %r12d, %edx
    jge .LrotateTheBoxwrd
    movslq %edx, %rax
    movzbl (%r9,%rax,1), %r8d  # colbuf[r]
    movl %r12d, %eax
    decl %eax
    subl %edx, %eax  # m-1-r
    cdqe 
    movb %r8b, (%r11,%rax,1)
    incl %edx
    jmp .LrotateTheBoxwr
.LrotateTheBoxwrd:
    movslq %r12d, %rax
    movb $0, (%r11,%rax,1)  # 行尾 NUL
    incl %ecx
    jmp .LrotateTheBoxcol
.LrotateTheBoxcold:
    leaq ptr61(%rip), %r9
    leaq buf61(%rip), %r8
    xorl %ecx, %ecx
.LrotateTheBoxptr:
    cmpl %r13d, %ecx
    jge .LrotateTheBoxptrd
    movl %ecx, %eax
    movl %r12d, %edx
    incl %edx
    imull %edx, %eax
    cdqe 
    leaq (%r8,%rax,1), %rdx
    movslq %ecx, %rax
    movq %rdx, (%r9,%rax,8)
    incl %ecx
    jmp .LrotateTheBoxptr
.LrotateTheBoxptrd:
    leaq ptr61(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

