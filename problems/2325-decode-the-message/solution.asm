; LeetCode 2325. Decode the Message
; char *decodeMessage(char *key, char *message)
; 按 key 中字母第一次出现的顺序建立替换表：
; 第 i 个新字母映射为字母表第 i 个字母。空格保持原样。
;
; System V AMD64 ABI: rdi = key, rsi = message, 返回值 rax = 静态缓冲区指针

default rel

section .bss
align 1
decode_map:
    resb 26
decode_used:
    resb 26
decode_buffer:
    resb 4096

section .text
global decodeMessage
decodeMessage:
    lea     r8, [rel decode_map]
    lea     r9, [rel decode_used]

    xor     eax, eax                ; 清空 used
.clear:
    cmp     eax, 26
    jge     .build
    mov     byte [r9 + rax], 0
    inc     eax
    jmp     .clear

.build:
    xor     ecx, ecx                ; key 下标
    xor     edx, edx                ; 下一个映射到的字母（0..25）
.key_loop:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .decode
    inc     ecx
    cmp     al, ' '
    je      .key_loop
    sub     eax, 'a'
    movzx   r10d, al                ; 原字母下标
    cmp     byte [r9 + r10], 0
    jne     .key_loop               ; 已出现过，跳过
    mov     byte [r9 + r10], 1
    mov     r11d, edx
    add     r11d, 'a'
    mov     byte [r8 + r10], r11b   ; map[原字母] = 新字母
    inc     edx
    jmp     .key_loop

.decode:
    lea     r9, [rel decode_buffer]
    xor     ecx, ecx
.msg_loop:
    movzx   eax, byte [rsi + rcx]
    test    al, al
    jz      .term
    cmp     al, ' '
    je      .store
    sub     eax, 'a'
    movzx   r10d, al
    mov     al, byte [r8 + r10]
.store:
    mov     byte [r9 + rcx], al
    inc     ecx
    jmp     .msg_loop
.term:
    mov     byte [r9 + rcx], 0
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
