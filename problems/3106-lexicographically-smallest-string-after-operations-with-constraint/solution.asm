; LeetCode 3106. Lexicographically Smallest String After Operations With Constraint
; char *getSmallestString(char *s, int k)
; 字符表首尾相接，修改一个字符到目标的距离取环上较短的一侧。
; 从左到右贪心：能改成 'a' 就改，否则用剩余 k 尽量减小当前字符。
;
; System V AMD64 ABI: rdi = s, esi = k, 返回值 rax

default rel

section .text
global getSmallestString
getSmallestString:
    xor     ecx, ecx                ; i = 0

.loop:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .done
    test    esi, esi
    jz      .done

    mov     edx, eax
    sub     edx, 'a'                ; d = 当前字符到 'a' 的直线距离
    mov     r8d, 26
    sub     r8d, edx                ; 26 - d
    cmp     r8d, edx
    jge     .have_dist
    mov     edx, r8d                ; dist = min(d, 26 - d)

.have_dist:
    cmp     esi, edx
    jl      .partial

    mov     byte [rdi + rcx], 'a'
    sub     esi, edx
    jmp     .next

.partial:
    sub     eax, esi                ; 剩余预算不足以到 'a'，尽量减小
    mov     byte [rdi + rcx], al
    xor     esi, esi
    jmp     .done

.next:
    inc     ecx
    jmp     .loop

.done:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
