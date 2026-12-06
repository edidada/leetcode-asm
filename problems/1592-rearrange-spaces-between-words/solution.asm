; LeetCode 1592. Rearrange Spaces Between Words
; char *reorderSpaces(char *text)
; 统计空格数与单词数，把空格尽量平均地分配到单词之间，多余的空格放到末尾。
;
; System V AMD64 ABI: rdi = text, 返回值 rax = 结果字符串

default rel

section .bss
align 1
reorder_buffer:
    resb 512

section .text
global reorderSpaces
reorderSpaces:
    push    rbx
    push    r12
    push    r13
    lea     rsi, [rel reorder_buffer]

    ; 统计空格与单词
    xor     r8d, r8d                ; 空格数
    xor     r9d, r9d                ; 单词数
    xor     ecx, ecx
    mov     r10d, 1                 ; 上一个字符是空格/开头
.count:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .build
    cmp     al, ' '
    jne     .nonspace
    inc     r8d
    mov     r10d, 1
    jmp     .count_next
.nonspace:
    test    r10d, r10d
    jz      .count_next
    inc     r9d
    xor     r10d, r10d
.count_next:
    inc     ecx
    jmp     .count

.build:
    test    r9d, r9d
    jz      .empty
    mov     r11d, r9d
    dec     r11d                    ; 单词间隙数
    test    r11d, r11d
    jz      .single
    mov     eax, r8d
    xor     edx, edx
    div     r11d
    mov     ebx, eax                ; 每个间隙的空格数
    mov     r12d, edx               ; 末尾多余空格数
    jmp     .copy_start
.single:
    xor     ebx, ebx
    mov     r12d, r8d

.copy_start:
    xor     r10d, r10d              ; 输出位置
    xor     r13d, r13d              ; 已输出单词数
.copy_loop:
.skip:
    movzx   eax, byte [rdi]
    test    al, al
    jz      .tail
    cmp     al, ' '
    jne     .word
    inc     rdi
    jmp     .skip
.word:
    test    r13d, r13d
    jz      .emit_chars
    mov     ecx, ebx
.sep:
    test    ecx, ecx
    jz      .emit_chars
    mov     byte [rsi + r10], ' '
    inc     r10d
    dec     ecx
    jmp     .sep
.emit_chars:
    movzx   eax, byte [rdi]
    test    al, al
    jz      .word_done
    cmp     al, ' '
    je      .word_done
    mov     byte [rsi + r10], al
    inc     r10d
    inc     rdi
    jmp     .emit_chars
.word_done:
    inc     r13d
    jmp     .copy_loop
.tail:
    mov     ecx, r12d
.tail_loop:
    test    ecx, ecx
    jz      .terminate
    mov     byte [rsi + r10], ' '
    inc     r10d
    dec     ecx
    jmp     .tail_loop
.terminate:
    mov     byte [rsi + r10], 0
    mov     rax, rsi
    pop     r13
    pop     r12
    pop     rbx
    ret
.empty:
    mov     byte [rsi], 0
    mov     rax, rsi
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
