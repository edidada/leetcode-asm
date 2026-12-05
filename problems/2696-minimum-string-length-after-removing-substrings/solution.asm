; LeetCode 2696. Minimum String Length After Removing Substrings
; int minLength(char *s)
; 用字符栈扫描：若当前字符能与栈顶组成 "AB" 或 "CD"，就弹出栈顶；
; 否则把当前字符入栈。最终栈的大小就是答案。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .bss
minlength_stack:
    resb 100001

section .text
global minLength
minLength:
    lea     r8, [rel minlength_stack]
    xor     eax, eax                ; 栈大小

.loop:
    mov     cl, byte [rdi]
    test    cl, cl
    jz      .done

    test    eax, eax
    jz      .push

    mov     dl, byte [r8 + rax - 1] ; 栈顶字符
    cmp     dl, 'A'
    jne     .check_cd
    cmp     cl, 'B'
    je      .pop
.check_cd:
    cmp     dl, 'C'
    jne     .push
    cmp     cl, 'D'
    je      .pop

.push:
    mov     byte [r8 + rax], cl
    inc     eax
    inc     rdi
    jmp     .loop

.pop:
    dec     eax
    inc     rdi
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
