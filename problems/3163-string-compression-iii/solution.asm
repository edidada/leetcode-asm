; LeetCode 3163. String Compression III
; char *compressedString(char *word)
; 按连续相同字符分段，每段最多 9 个字符，输出 "计数 + 字符"。
; 结果写入静态缓冲区。
;
; System V AMD64 ABI: rdi = word, 返回值 rax

default rel

section .bss
cs_buf:
    resb 200005

section .text
global compressedString
compressedString:
    lea     r8, [rel cs_buf]
    xor     ecx, ecx                ; 输入下标
    xor     edx, edx                ; 输出下标
.outer:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    je      .done
    mov     r9d, eax                ; 当前字符
    xor     r10d, r10d              ; 本段计数
.inner:
    cmp     r10d, 9
    jge     .emit
    movzx   eax, byte [rdi + rcx]
    cmp     eax, r9d
    jne     .emit
    inc     r10d
    inc     ecx
    jmp     .inner
.emit:
    lea     eax, [r10 + '0']
    mov     byte [r8 + rdx], al
    inc     edx
    mov     byte [r8 + rdx], r9b
    inc     edx
    jmp     .outer
.done:
    mov     byte [r8 + rdx], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
