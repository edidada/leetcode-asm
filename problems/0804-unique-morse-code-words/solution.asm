; LeetCode 804. Unique Morse Code Words
; int uniqueMorseRepresentations(char **words, int wordsSize)
; 把每个单词翻译成摩斯串，与已收集的串逐一比较，只统计新出现的。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize

default rel
%define MAXW 200

section .rodata
; 每个字母固定 5 字节（摩斯串 + 0 填充），避免 .rodata 里放绝对地址
morse_codes:
    db ".-", 0, 0, 0
    db "-...", 0
    db "-.-.", 0
    db "-..", 0, 0
    db ".", 0, 0, 0, 0
    db "..-.", 0
    db "--.", 0, 0
    db "....", 0
    db "..", 0, 0, 0
    db ".---", 0
    db "-.-", 0, 0
    db ".-..", 0
    db "--", 0, 0, 0
    db "-.", 0, 0, 0
    db "---", 0, 0
    db ".--.", 0
    db "--.-", 0
    db ".-.", 0, 0
    db "...", 0, 0
    db "-", 0, 0, 0, 0
    db "..-", 0, 0
    db "...-", 0
    db ".--", 0, 0
    db "-..-", 0
    db "-.--", 0
    db "--..", 0

section .bss
align 8
uw_list: resq MAXW
uw_pool: resb 8000

section .text
global uniqueMorseRepresentations
uniqueMorseRepresentations:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; words
    mov     r13d, esi               ; n
    lea     r14, [rel uw_list]
    lea     r15, [rel uw_pool]
    xor     ebp, ebp                ; i
    xor     r10d, r10d              ; 唯一计数
.outer:
    cmp     ebp, r13d
    jge     .done
    movsxd  rax, ebp
    mov     rdi, [r12 + rax*8]      ; word
    mov     rbx, r15                ; 译码串起点
    mov     r9, r15                 ; 写入位置
.wcpy:
    movzx   eax, byte [rdi]
    test    eax, eax
    jz      .wcend
    sub     eax, 'a'
    imul    eax, 5
    lea     rsi, [rel morse_codes]
    add     rsi, rax
.mch:
    movzx   eax, byte [rsi]
    test    eax, eax
    jz      .mchend
    mov     [r9], al
    inc     r9
    inc     rsi
    jmp     .mch
.mchend:
    inc     rdi
    jmp     .wcpy
.wcend:
    mov     byte [r9], 0
    lea     rax, [r9 + 1]
    mov     r15, rax
    xor     ecx, ecx
.dup:
    cmp     ecx, r10d
    jge     .newone
    movsxd  rax, ecx
    mov     rdi, [r14 + rax*8]
    mov     rsi, rbx
    call    zstrcmp
    test    eax, eax
    jnz     .next
    inc     ecx
    jmp     .dup
.newone:
    movsxd  rax, r10d
    mov     [r14 + rax*8], rbx
    inc     r10d
.next:
    inc     ebp
    jmp     .outer
.done:
    mov     eax, r10d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; zstrcmp：rsi 与 rdi 比较，相等返回 1，否则 0（只破坏 eax/edx/rsi/rdi）
zstrcmp:
.zc:
    movzx   eax, byte [rsi]
    movzx   edx, byte [rdi]
    cmp     eax, edx
    jne     .zno
    test    eax, eax
    jz      .zyes
    inc     rsi
    inc     rdi
    jmp     .zc
.zyes:
    mov     eax, 1
    ret
.zno:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits