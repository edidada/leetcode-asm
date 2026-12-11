# LeetCode 2325. Decode the Message
# char *decodeMessage(char *key, char *message)
# 按 key 中字母第一次出现的顺序建立替换表：
# 第 i 个新字母映射为字母表第 i 个字母。空格保持原样。
#
# System V AMD64 ABI: rdi = key, rsi = message, 返回值 rax = 静态缓冲区指针

    .text
    .globl  decodeMessage
    .type   decodeMessage, @function
decodeMessage:
    leaq    decode_map(%rip), %r8
    leaq    decode_used(%rip), %r9

    xorl    %eax, %eax              # 清空 used
.Ldm_clear:
    cmpl    $26, %eax
    jge     .Ldm_build
    movb    $0, (%r9,%rax)
    incl    %eax
    jmp     .Ldm_clear

.Ldm_build:
    xorl    %ecx, %ecx              # key 下标
    xorl    %edx, %edx              # 下一个映射到的字母（0..25）
.Ldm_key_loop:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Ldm_decode
    incl    %ecx
    cmpb    $32, %al                # ' '
    je      .Ldm_key_loop
    subl    $97, %eax               # 'a'
    movzbl  %al, %r10d              # 原字母下标
    cmpb    $0, (%r9,%r10)
    jne     .Ldm_key_loop           # 已出现过，跳过
    movb    $1, (%r9,%r10)
    movl    %edx, %r11d
    addl    $97, %r11d              # 'a'
    movb    %r11b, (%r8,%r10)       # map[原字母] = 新字母
    incl    %edx
    jmp     .Ldm_key_loop

.Ldm_decode:
    leaq    decode_buffer(%rip), %r9
    xorl    %ecx, %ecx
.Ldm_msg_loop:
    movzbl  (%rsi,%rcx), %eax
    testb   %al, %al
    jz      .Ldm_term
    cmpb    $32, %al                # ' '
    je      .Ldm_store
    subl    $97, %eax               # 'a'
    movzbl  %al, %r10d
    movb    (%r8,%r10), %al
.Ldm_store:
    movb    %al, (%r9,%rcx)
    incl    %ecx
    jmp     .Ldm_msg_loop
.Ldm_term:
    movb    $0, (%r9,%rcx)
    movq    %r9, %rax
    ret
    .size   decodeMessage, .-decodeMessage

    .bss
    .align  1
decode_map:
    .zero   26
decode_used:
    .zero   26
decode_buffer:
    .zero   4096

    .section .note.GNU-stack,"",@progbits