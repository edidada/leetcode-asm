; LeetCode 1758. Minimum Changes To Make Alternating String
; int minOperationsString(char *s)
; 统计与 0101... 和 1010... 两种交替模式不同的位置数，取较小值。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global minOperationsString
minOperationsString:
    xor     eax, eax                ; 与 0101... 不同的字符数
    xor     ecx, ecx                ; 下标

.loop:
    mov     dl, byte [rdi + rcx]
    test    dl, dl
    jz      .done
    mov     r8b, '0'
    test    cl, 1
    jz      .compare
    mov     r8b, '1'

.compare:
    cmp     dl, r8b
    je      .next
    inc     eax

.next:
    inc     ecx
    jmp     .loop

.done:
    mov     edx, ecx                ; 字符串长度
    sub     edx, eax                ; 与 1010... 不同的字符数
    cmp     eax, edx
    cmovg   eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
