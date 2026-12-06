; LeetCode 1859. Sorting the Sentence
; char *sortSentence(char *s)
; 每个单词末尾的数字就是它在结果中的位置。先记录每个单词的指针和长度，
; 再按数字顺序拼接（去掉末尾数字）到静态缓冲区。
;
; System V AMD64 ABI: rdi = s, 返回值 rax = 静态缓冲区指针

default rel

section .bss
align 8
ss_ptrs:
    resq 10
ss_lens:
    resd 10
ss_buffer:
    resb 512

section .text
global sortSentence
sortSentence:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    lea     r15, [rel ss_ptrs]
    lea     rbx, [rel ss_lens]
    xor     r13d, r13d              ; 扫描下标

    xor     eax, eax                ; 清空指针表，避免复用上一次调用
.clear:
    cmp     eax, 10
    jge     .scan
    mov     qword [r15 + rax*8], 0
    inc     eax
    jmp     .clear

.scan:
    movzx   eax, byte [r12 + r13]
    test    al, al
    jz      .build
    cmp     al, ' '
    je      .skip_space
    mov     r14d, r13d              ; 单词起点
.advance:
    movzx   eax, byte [r12 + r13]
    test    al, al
    jz      .word_end
    cmp     al, ' '
    je      .word_end
    inc     r13d
    jmp     .advance

.word_end:
    lea     ecx, [r13 - 1]          ; 末尾数字的位置
    movzx   edx, byte [r12 + rcx]
    sub     edx, '0'                ; 序号 1..9
    lea     rax, [r12 + r14]        ; 单词指针
    mov     [r15 + rdx*8], rax
    mov     eax, ecx
    sub     eax, r14d               ; 单词长度（不含数字）
    mov     [rbx + rdx*4], eax
    jmp     .scan                   ; r13 指向空格或 NUL

.skip_space:
    inc     r13d
    jmp     .scan

.build:
    lea     r8, [rel ss_buffer]
    xor     ecx, ecx                ; 输出下标
    mov     edx, 1                  ; 序号从 1 开始
.bloop:
    mov     rsi, [r15 + rdx*8]
    test    rsi, rsi
    jz      .done
    test    ecx, ecx
    jz      .no_space
    mov     byte [r8 + rcx], ' '
    inc     ecx
.no_space:
    mov     r10d, [rbx + rdx*4]
    xor     r11d, r11d
.copyloop:
    cmp     r11d, r10d
    jge     .next_word
    mov     al, byte [rsi + r11]
    mov     byte [r8 + rcx], al
    inc     ecx
    inc     r11d
    jmp     .copyloop
.next_word:
    inc     edx
    jmp     .bloop

.done:
    mov     byte [r8 + rcx], 0
    mov     rax, r8

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
