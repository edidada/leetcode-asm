; LeetCode 1614. Maximum Nesting Depth of the Parentheses
; int maxDepthString(char *s)
; 扫描字符串，遇到 '(' 深度加一，遇到 ')' 深度减一，同时维护最大深度。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global maxDepthString
maxDepthString:
    xor     eax, eax                ; max depth
    xor     edx, edx                ; current depth
    xor     ecx, ecx                ; index

.loop:
    movzx   r8d, byte [rdi + rcx]
    test    r8d, r8d
    jz      .done
    cmp     r8d, '('
    jne     .maybe_close
    inc     edx
    cmp     edx, eax
    cmovg   eax, edx
    jmp     .next

.maybe_close:
    cmp     r8d, ')'
    jne     .next
    dec     edx

.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
