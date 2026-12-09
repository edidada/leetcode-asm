; LeetCode 921. Minimum Add to Make Parentheses Valid
; int minAddToMakeValid(char *s)
; 统计未匹配的右括号与最后剩余的左括号数，两者之和即需要补的括号数。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global minAddToMakeValid
minAddToMakeValid:
    xor     r8d, r8d                ; 待补右括号
    xor     r9d, r9d                ; 当前深度
    xor     ecx, ecx
.loop:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .done
    cmp     eax, 40                 ; '('
    jne     .close
    inc     r9d
    jmp     .next
.close:
    test    r9d, r9d
    jz      .need
    dec     r9d
    jmp     .next
.need:
    inc     r8d
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r8d
    add     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits