; LeetCode 1796. Second Largest Digit in a String
; int secondHighest(char *s)
; 扫描字符串中的数字字符，维护最大的两个不同数字。
;
; System V AMD64 ABI: rdi = s, 返回值 eax；不存在时返回 -1

default rel

section .text
global secondHighest
secondHighest:
    mov     r8d, -1                 ; 最大数字
    mov     r9d, -1                 ; 第二大数字

.loop:
    mov     al, byte [rdi]
    test    al, al
    jz      .done
    cmp     al, '0'
    jb      .next
    cmp     al, '9'
    ja      .next

    sub     al, '0'
    movzx   eax, al
    cmp     eax, r8d
    jg      .new_max
    cmp     eax, r8d
    je      .next                   ; 重复的最大值不改变结果
    cmp     eax, r9d
    jle     .next
    mov     r9d, eax
    jmp     .next

.new_max:
    mov     r9d, r8d
    mov     r8d, eax

.next:
    inc     rdi
    jmp     .loop

.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
