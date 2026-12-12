# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3280. Convert Date to Binary
    # char *convertDateToBinary(char *date)
    # 解析 YYYY-MM-DD，把年、月、日分别转成二进制（无前导零），用 '-' 连接。
    #
    # System V AMD64 ABI: rdi = date, 返回值 rax
    .bss
    .balign 8
dt_out:
    .zero 128 * 1
    .text
    .globl convertDateToBinary
convertDateToBinary:
    movq %rdi, %rsi  # date
    leaq dt_out(%rip), %rdi
    # year
    movzbl (%rsi), %eax
    subl $48, %eax
    imull $1000, %eax, %eax
    movzbl 1(%rsi), %ecx
    subl $48, %ecx
    imull $100, %ecx, %ecx
    addl %ecx, %eax
    movzbl 2(%rsi), %ecx
    subl $48, %ecx
    imull $10, %ecx, %ecx
    addl %ecx, %eax
    movzbl 3(%rsi), %ecx
    subl $48, %ecx
    addl %ecx, %eax
    call .LconvertDateToBinaryemit
    movb $45, (%rdi)
    incq %rdi
    # month
    movzbl 5(%rsi), %eax
    subl $48, %eax
    imull $10, %eax, %eax
    movzbl 6(%rsi), %ecx
    subl $48, %ecx
    addl %ecx, %eax
    call .LconvertDateToBinaryemit
    movb $45, (%rdi)
    incq %rdi
    # day
    movzbl 8(%rsi), %eax
    subl $48, %eax
    imull $10, %eax, %eax
    movzbl 9(%rsi), %ecx
    subl $48, %ecx
    addl %ecx, %eax
    call .LconvertDateToBinaryemit
    movb $0, (%rdi)
    leaq dt_out(%rip), %rax
    ret
    # eax = 数值，rdi = 输出位置；写完后 rdi 前移
.LconvertDateToBinaryemit:
    subq $40, %rsp
    xorl %ecx, %ecx
    testl %eax, %eax
    jnz .LconvertDateToBinarybits
    movb $48, (%rsp)
    movl $1, %ecx
    jmp .LconvertDateToBinarywrite
.LconvertDateToBinarybits:
    movl %eax, %r8d
.LconvertDateToBinarybloop:
    testl %r8d, %r8d
    jz .LconvertDateToBinarywrite
    movl %r8d, %edx
    andl $1, %edx
    addl $48, %edx
    movb %dl, (%rsp,%rcx,1)
    incl %ecx
    shrl $1, %r8d
    jmp .LconvertDateToBinarybloop
.LconvertDateToBinarywrite:
    movl %ecx, %edx
.LconvertDateToBinaryrev:
    decl %edx
    js .LconvertDateToBinaryend
    movb (%rsp,%rdx,1), %al
    movb %al, (%rdi)
    incq %rdi
    jmp .LconvertDateToBinaryrev
.LconvertDateToBinaryend:
    addq $40, %rsp
    ret
    .section .note.GNU-stack,"",@progbits

