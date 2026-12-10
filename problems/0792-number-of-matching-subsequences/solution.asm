; LeetCode 792. Number of Matching Subsequences
; int numMatchingSubseq(char* s, char** words, int wordsSize)
;
; 对每个 word 双指针扫描：在 s 中顺序匹配每个字符。

section .text
global numMatchingSubseq
numMatchingSubseq:
    xor     r8d, r8d           ; 计数
    xor     r9d, r9d           ; word 下标
.wl:
    cmp     r9d, edx
    jge     .done
    movsxd  rax, r9d
    mov     r10, [rsi + rax*8] ; word
    xor     ecx, ecx           ; s 指针
    xor     r11d, r11d         ; word 指针
.chk:
    movzx   eax, byte [r10 + r11]
    test    eax, eax
    jz      .match
.scan:
    movzx   ebx, byte [rdi + rcx]
    test    ebx, ebx
    jz      .next
    inc     ecx
    cmp     ebx, eax
    jne     .scan
    inc     r11d
    jmp     .chk
.match:
    inc     r8d
.next:
    inc     r9d
    jmp     .wl
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits