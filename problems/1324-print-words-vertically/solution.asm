; LeetCode 1324. Print Words Vertically
; char **printVertically(char *s, int *returnSize)
; 先把句子按空格切成单词（记录指针与长度），再按列号 i 从 0 到最长单词长度-1，
; 依次取每个单词的第 i 个字符（不足则补空格），去掉行尾空格后作为一行。
;
; System V AMD64 ABI: rdi = s, rsi = returnSize

default rel
%define MAXW 210

section .bss
align 8
pw_ptr:  resq MAXW
pw_len:  resd MAXW
pw_rows: resq MAXW
pw_pool: resb 44000

section .text
global printVertically
printVertically:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    mov     r13, rsi                ; returnSize
    lea     r14, [rel pw_ptr]
    lea     r15, [rel pw_len]
    xor     ebp, ebp                ; 单词数
.words:
    movzx   eax, byte [r12]
    test    eax, eax
    jz      .gotwords
    cmp     eax, ' '
    jne     .word
    inc     r12
    jmp     .words
.word:
    movsxd  rax, ebp
    mov     [r14 + rax*8], r12      ; 单词起点
    mov     rbx, r12
.scan:
    movzx   eax, byte [rbx]
    test    eax, eax
    jz      .scanend
    cmp     eax, ' '
    je      .scanend
    inc     rbx
    jmp     .scan
.scanend:
    mov     rax, rbx
    sub     rax, r12                ; 长度
    movsxd  rcx, ebp
    mov     [r15 + rcx*4], eax
    mov     r12, rbx
    inc     ebp
    jmp     .words

.gotwords:
    ; 最长单词长度
    xor     r8d, r8d                ; maxLen
    xor     ecx, ecx
.maxloop:
    cmp     ecx, ebp
    jge     .makelines
    movsxd  rax, ecx
    mov     edx, [r15 + rax*4]
    cmp     edx, r8d
    jle     .maxnext
    mov     r8d, edx
.maxnext:
    inc     ecx
    jmp     .maxloop

.makelines:
    mov     [r13], r8d              ; *returnSize = maxLen
    lea     r9, [rel pw_pool]       ; 当前行缓冲
    lea     r10, [rel pw_rows]      ; 行指针数组
    xor     ebx, ebx                ; i = 列号
.col:
    cmp     ebx, r8d
    jge     .done
    movsxd  rax, ebx
    mov     [r10 + rax*8], r9       ; 记录该行起点
    mov     r11, r9                 ; 写入位置
    xor     ecx, ecx                ; 单词序号
.wloop:
    cmp     ecx, ebp
    jge     .wdone
    movsxd  rax, ecx
    mov     edx, [r15 + rax*4]      ; 该词长度
    cmp     ebx, edx
    jge     .pad
    mov     rsi, [r14 + rax*8]
    movsxd  rdx, ebx
    movzx   eax, byte [rsi + rdx]
    jmp     .store
.pad:
    mov     eax, ' '
.store:
    mov     [r11], al
    inc     r11
    inc     ecx
    jmp     .wloop
.wdone:
    ; 去掉行尾空格
.trim:
    cmp     r11, r9
    jbe     .trimmed
    cmp     byte [r11 - 1], ' '
    jne     .trimmed
    dec     r11
    jmp     .trim
.trimmed:
    mov     byte [r11], 0
    lea     rax, [r11 + 1]
    mov     r9, rax
    inc     ebx
    jmp     .col
.done:
    lea     rax, [rel pw_rows]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits