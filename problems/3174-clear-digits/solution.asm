; LeetCode 3174. Clear Digits
; char *clearDigits(char *s)
; 用栈保存字母：遇到字母入栈，遇到数字则弹出栈顶字母。
; 结果写入静态缓冲区并补 '\0'。
;
; System V AMD64 ABI: rdi = s, 返回值 rax

default rel

section .bss
clear_digits_buf:
    resb 128

section .text
global clearDigits
clearDigits:
    lea     r8, [rel clear_digits_buf]
    xor     edx, edx                    ; stack length
    xor     ecx, ecx                    ; i = 0

.loop:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    je      .done
    cmp     eax, '0'
    jb      .push_char
    cmp     eax, '9'
    ja      .push_char

    ; digit: remove the closest non-digit on the left
    test    edx, edx
    jz      .next
    dec     edx
    jmp     .next

.push_char:
    mov     byte [r8 + rdx], al
    inc     edx

.next:
    inc     ecx
    jmp     .loop

.done:
    mov     byte [r8 + rdx], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
