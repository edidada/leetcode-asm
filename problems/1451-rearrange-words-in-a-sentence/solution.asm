; LeetCode 1451. Rearrange Words in a Sentence
; char *arrangeWords(char *text)
; 解析出所有单词，按长度做稳定插入排序，最后拼接为静态缓冲区中的字符串。
; 输出时统一小写，并把首字母大写。
;
; System V AMD64 ABI: rdi = text, 返回值 rax

default rel

section .bss
arrange_words:
    resb 100016
arrange_starts:
    resd 50005
arrange_lens:
    resd 50005

section .text
global arrangeWords
arrangeWords:
    push    rbx
    lea     r8, [rel arrange_starts]
    lea     r9, [rel arrange_lens]
    xor     ecx, ecx                ; 输入下标
    xor     r10d, r10d              ; 单词数量

.parse_skip:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .parse_done
    cmp     al, ' '
    je      .skip_one
    mov     r11d, ecx               ; 单词起始位置
    xor     edx, edx                ; 单词长度
.scan_word:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .end_word
    cmp     al, ' '
    je      .end_word
    inc     ecx
    inc     edx
    jmp     .scan_word
.end_word:
    mov     dword [r8 + r10*4], r11d
    mov     dword [r9 + r10*4], edx
    inc     r10d
    jmp     .parse_skip
.skip_one:
    inc     ecx
    jmp     .parse_skip

.parse_done:
    ; 按长度稳定插入排序
    mov     ecx, 1
.sort_outer:
    cmp     ecx, r10d
    jge     .sort_done
    mov     r11d, dword [r8 + rcx*4]
    mov     edx, dword [r9 + rcx*4]
    mov     esi, ecx
.sort_inner:
    test    esi, esi
    jz      .place
    lea     eax, [rsi - 1]
    mov     ebx, dword [r9 + rax*4]
    cmp     ebx, edx
    jle     .place
    mov     ebx, dword [r8 + rax*4]
    mov     dword [r8 + rsi*4], ebx
    mov     ebx, dword [r9 + rax*4]
    mov     dword [r9 + rsi*4], ebx
    dec     esi
    jmp     .sort_inner
.place:
    mov     dword [r8 + rsi*4], r11d
    mov     dword [r9 + rsi*4], edx
    inc     ecx
    jmp     .sort_outer

.sort_done:
    lea     r11, [rel arrange_words]
    xor     ecx, ecx                ; 单词下标
    xor     edx, edx                ; 输出下标
.build_outer:
    cmp     ecx, r10d
    jge     .build_done
    test    ecx, ecx
    jz      .no_space
    mov     byte [r11 + rdx], ' '
    inc     edx
.no_space:
    mov     esi, dword [r8 + rcx*4] ; 起始位置
    mov     eax, dword [r9 + rcx*4]
    add     eax, esi                ; 结束位置
.copy_word:
    cmp     esi, eax
    jge     .word_done
    mov     bl, byte [rdi + rsi]
    cmp     bl, 'A'
    jb      .store_char
    cmp     bl, 'Z'
    ja      .store_char
    add     bl, 32                  ; 转小写
.store_char:
    mov     byte [r11 + rdx], bl
    inc     edx
    inc     esi
    jmp     .copy_word
.word_done:
    inc     ecx
    jmp     .build_outer

.build_done:
    mov     byte [r11 + rdx], 0
    mov     al, byte [r11]
    cmp     al, 'a'
    jb      .ret
    cmp     al, 'z'
    ja      .ret
    sub     al, 32                  ; 首字母大写
    mov     byte [r11], al
.ret:
    mov     rax, r11
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
