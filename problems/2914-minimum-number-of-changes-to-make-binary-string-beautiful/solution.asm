; LeetCode 2914. Minimum Number of Changes to Make Binary String Beautiful
; int minChangesBeautiful(char *s)
; 把字符串两两分组，每组两个字符不同则需要一次修改。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global minChangesBeautiful
minChangesBeautiful:
    xor     eax, eax                ; 修改次数
    xor     ecx, ecx                ; 分组起点
.loop:
    cmp     byte [rdi + rcx], 0
    je      .done
    mov     r8b, byte [rdi + rcx]
    cmp     r8b, byte [rdi + rcx + 1]
    je      .next
    inc     eax
.next:
    add     ecx, 2
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
