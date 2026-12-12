; LeetCode 824. Goat Latin
; char *toGoatLatin(char *sentence)
; 逐词转换：元音开头直接保留，辅音开头把首字母搬到词尾；再补 "ma" 与 i 个 'a'。
;
; System V AMD64 ABI: rdi = sentence

default rel

section .bss
align 8
gl_out:     resb 4005

section .text
global toGoatLatin
toGoatLatin:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; 输入
    lea     rbx, [rel gl_out]       ; 输出
    xor     r15d, r15d              ; 输出长度
    mov     r14d, 1                 ; 第几个单词
    xor     ecx, ecx                ; 输入下标
.words:
    cmp     byte [r12 + rcx], 0
    je      .finish
    ; 跳过多余的空白（保留一个空格）
    cmp     byte [r12 + rcx], 32
    jne     .word
    movsxd  rax, r15d
    mov     byte [rbx + rax], 32
    inc     r15d
    inc     ecx
    jmp     .words
.word:
    mov     r13d, ecx               ; 词首下标
    ; 找到词尾
.findend:
    movzx   eax, byte [r12 + rcx]
    test    eax, eax
    jz      .emit
    cmp     eax, 32
    je      .emit
    inc     ecx
    jmp     .findend
.emit:
    ; 判断首字母是否元音
    movzx   eax, byte [r12 + r13]
    or      eax, 32                 ; 统一小写比较
    cmp     eax, 97
    je      .vowel
    cmp     eax, 101
    je      .vowel
    cmp     eax, 105
    je      .vowel
    cmp     eax, 111
    je      .vowel
    cmp     eax, 117
    je      .vowel
    ; 辅音：先写首字母之后的字符
    lea     r8d, [r13d + 1]
.ccopy:
    cmp     r8d, ecx
    jge     .ctail
    movsxd  rax, r15d
    movsxd  rdx, r8d
    mov     r9b, [r12 + rdx]
    mov     [rbx + rax], r9b
    inc     r15d
    inc     r8d
    jmp     .ccopy
.ctail:
    movsxd  rax, r15d
    movsxd  rdx, r13d
    mov     r9b, [r12 + rdx]
    mov     [rbx + rax], r9b
    inc     r15d
    jmp     .suffix
.vowel:
    mov     r8d, r13d
.vcopy:
    cmp     r8d, ecx
    jge     .suffix
    movsxd  rax, r15d
    movsxd  rdx, r8d
    mov     r9b, [r12 + rdx]
    mov     [rbx + rax], r9b
    inc     r15d
    inc     r8d
    jmp     .vcopy
.suffix:
    movsxd  rax, r15d
    mov     byte [rbx + rax], 109    ; 'm'
    mov     byte [rbx + rax + 1], 97 ; 'a'
    add     r15d, 2
    xor     r8d, r8d
.aloop:
    cmp     r8d, r14d
    jge     .anext
    movsxd  rax, r15d
    mov     byte [rbx + rax], 97
    inc     r15d
    inc     r8d
    jmp     .aloop
.anext:
    inc     r14d
    jmp     .words
.finish:
    movsxd  rax, r15d
    mov     byte [rbx + rax], 0
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits