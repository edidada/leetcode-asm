; LeetCode 1544. Make The String Great
; char *makeGood(char *s)
; 用栈扫描：若当前字符与栈顶字符大小写不同但字母相同，则弹出栈顶；否则入栈。
;
; System V AMD64 ABI: rdi = s, 返回值 rax = 结果字符串

default rel

section .bss
align 1
make_good_buffer:
    resb 256

section .text
global makeGood
makeGood:
    lea     rsi, [rel make_good_buffer]
    xor     ecx, ecx                ; 栈长度
.loop:
    movzx   eax, byte [rdi]
    test    al, al
    jz      .done
    inc     rdi

    test    ecx, ecx
    jz      .push
    movzx   edx, byte [rsi + rcx - 1]
    mov     r8d, eax
    sub     r8d, edx
    mov     r9d, r8d
    sar     r9d, 31
    xor     r8d, r9d
    sub     r8d, r9d                ; |cur - top|
    cmp     r8d, 32
    jne     .push
    dec     ecx                     ; 大小写相反，弹出栈顶
    jmp     .loop
.push:
    mov     byte [rsi + rcx], al
    inc     ecx
    jmp     .loop
.done:
    mov     byte [rsi + rcx], 0
    mov     rax, rsi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
