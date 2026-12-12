; LeetCode 809. Expressive Words
; int expressiveWords(char* s, char** words, int wordsSize)
;
; 按“字符 + 连续长度”分段比较：
; 字符相同；S 段长度 >= 单词段长度；且若 S 段长度 > 单词段长度，S 段长度必须 >= 3。

section .text
global expressiveWords
expressiveWords:
    push    rbx
    push    rbp
    push    r12
    sub     rsp, 8
    mov     r12d, edx
    xor     r8d, r8d           ; 可扩展单词数
    xor     r9d, r9d           ; 单词下标
.wl:
    cmp     r9d, r12d
    jge     .done
    movsxd  rax, r9d
    mov     r10, [rsi + rax*8]
    xor     ecx, ecx           ; S 指针
    xor     r11d, r11d         ; word 指针
.seg:
    movzx   eax, byte [r10 + r11]
    test    eax, eax
    jz      .word_end
    movzx   ebx, byte [rdi + rcx]
    test    ebx, ebx
    jz      .next
    cmp     eax, ebx
    jne     .next
    ; 统计 S 段长度 -> edx
    xor     edx, edx
.s1:
    movzx   ebx, byte [rdi + rcx]
    cmp     ebx, eax
    jne     .s1d
    inc     edx
    inc     ecx
    jmp     .s1
.s1d:
    ; 统计 word 段长度 -> ebp
    xor     ebp, ebp
.w1:
    movzx   ebx, byte [r10 + r11]
    cmp     ebx, eax
    jne     .w1d
    inc     ebp
    inc     r11d
    jmp     .w1
.w1d:
    cmp     edx, ebp
    jl      .next
    je      .seg
    cmp     edx, 3
    jl      .next
    jmp     .seg
.word_end:
    movzx   ebx, byte [rdi + rcx]
    test    ebx, ebx
    jnz     .next
    inc     r8d
.next:
    inc     r9d
    jmp     .wl
.done:
    mov     eax, r8d
    add     rsp, 8
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits