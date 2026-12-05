; LeetCode 2710. Remove Trailing Zeros From a String
; char *removeTrailingZeros(char *num)
; 原地处理：找到字符串长度，不断把末尾的 '0' 改成 '\0'。
;
; System V AMD64 ABI: rdi = num, 返回值 rax = num

default rel

section .text
global removeTrailingZeros
removeTrailingZeros:
    mov     rax, rdi
    xor     ecx, ecx
.length:
    cmp     byte [rdi + rcx], 0
    je      .truncate
    inc     ecx
    jmp     .length

.truncate:
    cmp     ecx, 1                  ; 至少保留一个字符
    jle     .done
    cmp     byte [rdi + rcx - 1], '0'
    jne     .done
    dec     ecx
    mov     byte [rdi + rcx], 0
    jmp     .truncate

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
