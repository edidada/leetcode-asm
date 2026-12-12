; LeetCode 4131. Decrypt the Message
; char *decryptMessage(char *s)
;
; 消息由空格分隔的标记组成，每个标记是「小写字母 + '#' + 密钥」。
; 解密：把每个字母向前（字母表反向）移动 密钥 mod 26 位，然后删掉密钥。
; 输出总比输入短，所以直接在原缓冲区上双指针原地重写：读指针超前一截，
; 写指针不会覆盖尚未读取的字符。
;
; System V AMD64 ABI: rdi = s，返回解密后的字符串指针

default rel

section .text
global decryptMessage
decryptMessage:
    push    rbx
    mov     rbx, rdi                ; 返回原指针
    mov     r8, rdi                 ; 读指针
    mov     r9, rdi                 ; 写指针
.outer:
    movzx   eax, byte [r8]
    test    al, al
    jz      .done
    cmp     al, ' '
    jne     .token
    mov     byte [r9], al
    inc     r9
    inc     r8
    jmp     .outer
.token:
    mov     r10, r8                 ; 标记首字母位置
.scan:
    movzx   eax, byte [r8]
    cmp     al, '#'
    je      .hash
    inc     r8
    jmp     .scan
.hash:
    mov     r11, r8                 ; '#' 的位置
    inc     r8
    xor     ecx, ecx                ; key mod 26
.digits:
    movzx   eax, byte [r8]
    sub     eax, '0'
    cmp     eax, 9
    ja      .shift
    imul    ecx, ecx, 10
    add     ecx, eax
    mov     eax, ecx
    xor     edx, edx
    mov     esi, 26
    div     esi
    mov     ecx, edx
    inc     r8
    jmp     .digits
.shift:
    cmp     r10, r11
    jae     .outer
    movzx   eax, byte [r10]
    sub     eax, 'a'
    sub     eax, ecx
    jns     .no_adj
    add     eax, 26
.no_adj:
    add     eax, 'a'
    mov     byte [r9], al
    inc     r9
    inc     r10
    jmp     .shift
.done:
    mov     byte [r9], 0
    mov     rax, rbx
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
