# LeetCode 4131. Decrypt the Message
# char *decryptMessage(char *s)
#
# 消息由空格分隔的标记组成，每个标记是「小写字母 + '#' + 密钥」。
# 解密：把每个字母向前（字母表反向）移动 密钥 mod 26 位，然后删掉密钥。
# 输出总比输入短，所以直接在原缓冲区上双指针原地重写：读指针超前一截，
# 写指针不会覆盖尚未读取的字符。
#
# System V AMD64 ABI: rdi = s，返回解密后的字符串指针
# GAS (AT&T syntax)

    .text
    .globl  decryptMessage
    .type   decryptMessage, @function
decryptMessage:
    pushq   %rbx
    movq    %rdi, %rbx              # 返回原指针
    movq    %rdi, %r8               # 读指针
    movq    %rdi, %r9               # 写指针
.Las_outer:
    movzbl  (%r8), %eax
    testb   %al, %al
    jz      .Las_done
    cmpb    $32, %al                # ' '
    jne     .Las_token
    movb    %al, (%r9)
    incq    %r9
    incq    %r8
    jmp     .Las_outer
.Las_token:
    movq    %r8, %r10               # 标记首字母位置
.Las_scan:
    movzbl  (%r8), %eax
    cmpb    $35, %al                # '#'
    je      .Las_hash
    incq    %r8
    jmp     .Las_scan
.Las_hash:
    movq    %r8, %r11               # '#' 的位置
    incq    %r8
    xorl    %ecx, %ecx              # key mod 26
.Las_digits:
    movzbl  (%r8), %eax
    subl    $48, %eax               # '0'
    cmpl    $9, %eax
    ja      .Las_shift
    imull   $10, %ecx, %ecx
    addl    %eax, %ecx
    movl    %ecx, %eax
    xorl    %edx, %edx
    movl    $26, %esi
    divl    %esi
    movl    %edx, %ecx
    incq    %r8
    jmp     .Las_digits
.Las_shift:
    cmpq    %r11, %r10
    jae     .Las_outer
    movzbl  (%r10), %eax
    subl    $97, %eax               # 'a'
    subl    %ecx, %eax
    jns     .Las_no_adj
    addl    $26, %eax
.Las_no_adj:
    addl    $97, %eax
    movb    %al, (%r9)
    incq    %r9
    incq    %r10
    jmp     .Las_shift
.Las_done:
    movb    $0, (%r9)
    movq    %rbx, %rax
    popq    %rbx
    ret

    .section .note.GNU-stack,"",@progbits
