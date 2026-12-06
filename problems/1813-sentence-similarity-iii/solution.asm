; LeetCode 1813. Sentence Similarity III
; bool areSentencesSimilar(char *sentence1, char *sentence2)
; 把两个句子拆成单词，比较相同的前缀单词数和后缀单词数；
; 若前缀数 + 后缀数 >= 较短句子的单词数，则相似。
;
; System V AMD64 ABI: rdi = sentence1, rsi = sentence2, 返回值 al

default rel

section .text
global areSentencesSimilar
areSentencesSimilar:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 6144               ; 单词起始指针 + 长度数组

    mov     rbx, rdi                ; sentence1
    mov     r12, rsi                ; sentence2

    mov     rdi, rbx
    lea     rsi, [rsp]              ; starts1
    lea     rdx, [rsp + 4096]       ; lens1
    call    split_words
    mov     r13d, eax               ; n1

    mov     rdi, r12
    lea     rsi, [rsp + 2048]       ; starts2
    lea     rdx, [rsp + 5120]       ; lens2
    call    split_words
    mov     r14d, eax               ; n2

    xor     r15d, r15d              ; 已匹配的前缀单词数
.prefix:
    cmp     r15d, r13d
    jge     .true                   ; sentence1 被前缀完全消耗
    cmp     r15d, r14d
    jge     .true                   ; sentence2 被前缀完全消耗

    mov     rax, [rsp + r15*8]
    mov     r10d, [rsp + 4096 + r15*4]
    mov     rdx, [rsp + 2048 + r15*8]
    mov     r11d, [rsp + 5120 + r15*4]
    cmp     r10d, r11d
    jne     .suffix_setup

    xor     r8d, r8d
.cmp_bytes:
    cmp     r8d, r10d
    jge     .prefix_ok
    mov     cl, [rax + r8]
    cmp     cl, [rdx + r8]
    jne     .suffix_setup
    inc     r8d
    jmp     .cmp_bytes

.prefix_ok:
    inc     r15d
    jmp     .prefix

.suffix_setup:
    xor     r8d, r8d                ; 已匹配的后缀单词数
.suffix:
    mov     eax, r13d
    sub     eax, r8d
    dec     eax                     ; i1 = n1 - 1 - s
    mov     ecx, r14d
    sub     ecx, r8d
    dec     ecx                     ; i2 = n2 - 1 - s
    cmp     eax, r15d
    jl      .check                  ; 不能与前缀重叠
    cmp     ecx, r15d
    jl      .check

    mov     r9, [rsp + rax*8]
    mov     r10d, [rsp + 4096 + rax*4]
    mov     r11, [rsp + 2048 + rcx*8]
    mov     edx, [rsp + 5120 + rcx*4]
    cmp     r10d, edx
    jne     .check

    xor     eax, eax
.cmp2:
    cmp     eax, r10d
    jge     .suffix_ok
    mov     cl, [r9 + rax]
    cmp     cl, [r11 + rax]
    jne     .check
    inc     eax
    jmp     .cmp2

.suffix_ok:
    inc     r8d
    jmp     .suffix

.check:
    mov     eax, r13d
    cmp     eax, r14d
    jle     .min_ok
    mov     eax, r14d
.min_ok:
    mov     ecx, r15d
    add     ecx, r8d
    cmp     ecx, eax
    jge     .true

    xor     eax, eax
    jmp     .ret

.true:
    mov     eax, 1

.ret:
    add     rsp, 6144
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; int split_words(char *s, char **starts, int *lens)
; 按单个空格拆分，返回单词数。
split_words:
    xor     ecx, ecx                ; 单词数
    mov     r8, rdi
.loop:
    cmp     byte [r8], 0
    je      .done
    mov     [rsi + rcx*8], r8
    xor     r9d, r9d                ; 当前单词长度
.scan:
    mov     al, [r8]
    test    al, al
    jz      .end_word
    cmp     al, ' '
    je      .end_word
    inc     r8
    inc     r9d
    jmp     .scan
.end_word:
    mov     [rdx + rcx*4], r9d
    inc     ecx
    cmp     byte [r8], 0
    je      .done
    inc     r8                      ; 跳过空格
    jmp     .loop
.done:
    mov     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
