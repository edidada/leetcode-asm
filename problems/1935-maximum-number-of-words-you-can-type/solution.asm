; LeetCode 1935. Maximum Number of Words You Can Type
; int canBeTypedWords(char *text, char *brokenLetters)
; 用 256 字节表标记坏键，逐词检查是否含有坏键。
;
; System V AMD64 ABI: rdi = text, rsi = brokenLetters, 返回值 eax

default rel

section .text
global canBeTypedWords
canBeTypedWords:
    sub     rsp, 256
    mov     r9, rdi                 ; text
    mov     r8, rsp                 ; broken 表
    xor     eax, eax
    mov     ecx, 32
    mov     rdi, r8
    rep stosd                       ; 清零 256 字节

.fill:
    movzx   eax, byte [rsi]
    test    al, al
    jz      .scan
    mov     byte [r8 + rax], 1      ; 标记坏键
    inc     rsi
    jmp     .fill

.scan:
    xor     ecx, ecx                ; 可输入单词数
    mov     edx, 1                  ; 当前单词是否干净
.loop:
    movzx   eax, byte [r9]
    test    al, al
    jz      .end
    cmp     al, ' '
    je      .space
    cmp     byte [r8 + rax], 0
    je      .next
    xor     edx, edx                ; 出现坏键
.next:
    inc     r9
    jmp     .loop

.space:
    add     ecx, edx
    mov     edx, 1
    inc     r9
    jmp     .loop

.end:
    add     ecx, edx
    mov     eax, ecx
    add     rsp, 256
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
