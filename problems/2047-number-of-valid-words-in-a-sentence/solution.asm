; LeetCode 2047. Number of Valid Words in a Sentence
; int countValidWords(char *sentence)
; 按空格切分单词并逐字符校验：
;   - 不能含数字；
;   - 最多一个 '-'，且两侧都必须是字母；
;   - 最多一个 '!'、'.'、','，且必须在单词末尾；
;   - 其余字符只能是小写字母。
;
; System V AMD64 ABI: rdi = sentence, 返回值 eax

default rel

section .text
global countValidWords
countValidWords:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; sentence
    xor     r8d, r8d                ; 合法单词数
    xor     r13d, r13d              ; 扫描下标
.token:
    movzx   eax, byte [r12 + r13]
    test    al, al
    jz      .done
    cmp     al, ' '
    je      .lead_space
    mov     r9d, r13d               ; 单词起点
    mov     r14d, 1                 ; 当前单词合法
    xor     r15d, r15d              ; 连字符数量
    xor     ebx, ebx                ; 标点数量
.char:
    movzx   eax, byte [r12 + r13]
    test    al, al
    jz      .token_end
    cmp     al, ' '
    je      .token_end
    cmp     al, '0'
    jb      .not_digit
    cmp     al, '9'
    jbe     .invalid
.not_digit:
    cmp     al, 'a'
    jb      .not_lower
    cmp     al, 'z'
    jbe     .ok_char
.not_lower:
    cmp     al, '-'
    je      .hyphen
    cmp     al, '!'
    je      .punct
    cmp     al, '.'
    je      .punct
    cmp     al, ','
    je      .punct
    jmp     .invalid
.ok_char:
    inc     r13d
    jmp     .char
.hyphen:
    test    r15d, r15d
    jnz     .invalid
    inc     r15d
    cmp     r13d, r9d               ; 不能在单词开头
    je      .invalid
    movzx   ecx, byte [r12 + r13 - 1]
    cmp     cl, 'a'
    jb      .invalid
    cmp     cl, 'z'
    ja      .invalid
    movzx   ecx, byte [r12 + r13 + 1]
    cmp     cl, 'a'
    jb      .invalid
    cmp     cl, 'z'
    ja      .invalid
    inc     r13d
    jmp     .char
.punct:
    test    ebx, ebx
    jnz     .invalid
    inc     ebx
    movzx   ecx, byte [r12 + r13 + 1]
    test    cl, cl                  ; 必须是最后一个字符
    jz      .punct_ok
    cmp     cl, ' '
    je      .punct_ok
    jmp     .invalid
.punct_ok:
    inc     r13d
    jmp     .char
.invalid:
    mov     r14d, 0
.skip:
    movzx   eax, byte [r12 + r13]
    test    al, al
    jz      .token_end
    cmp     al, ' '
    je      .token_end
    inc     r13d
    jmp     .skip
.token_end:
    test    r14d, r14d
    jz      .after
    inc     r8d
.after:
    cmp     byte [r12 + r13], 0
    je      .done
    inc     r13d
    jmp     .token
.lead_space:
    inc     r13d
    jmp     .token
.done:
    mov     eax, r8d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
