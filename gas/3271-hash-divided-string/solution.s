# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3271. Hash Divided String
    # char *stringHash(char *s, int k)
    # 把字符串按每 k 个字符分块，块内字母和模 26 得到结果字符，
    # 结果写入静态缓冲区（每次调用清空）。
    #
    # System V AMD64 ABI: rdi = s, esi = k, 返回值 rax
    .bss
    .balign 8
hd_out:
    .zero 1024 * 1
    .text
    .globl stringHash
stringHash:
    leaq hd_out(%rip), %r8
    movb $0, (%r8)
    # 计算长度
    xorl %ecx, %ecx
.LstringHashlen:
    movb (%rdi,%rcx,1), %al
    testb %al, %al
    jz .LstringHashlen_done
    incl %ecx
    jmp .LstringHashlen
.LstringHashlen_done:
    movl %ecx, %eax
    xorl %edx, %edx
    divl %esi  # eax = 块数
    movl %eax, %r9d
    xorl %r10d, %r10d  # 块下标
    xorl %r11d, %r11d  # 源位置
.LstringHashblock:
    cmpl %r9d, %r10d
    jge .LstringHashdone
    xorl %edx, %edx  # 字母和
    xorl %ecx, %ecx  # 块内偏移
.LstringHashinner:
    cmpl %esi, %ecx
    jge .LstringHashemit
    movzbl (%rdi,%r11,1), %eax
    subl $97, %eax
    addl %eax, %edx
    incq %r11
    incl %ecx
    jmp .LstringHashinner
.LstringHashemit:
    movl %edx, %eax
    xorl %edx, %edx
    movl $26, %ecx
    divl %ecx
    addl $97, %edx
    movb %dl, (%r8,%r10,1)
    incl %r10d
    jmp .LstringHashblock
.LstringHashdone:
    movb $0, (%r8,%r10,1)
    movq %r8, %rax
    ret
    .section .note.GNU-stack,"",@progbits

