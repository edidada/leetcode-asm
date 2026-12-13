; LeetCode 395. Longest Substring with At Least K Repeating Characters
; int longestSubstring(char *s, int k)
;
; 分治：统计区间字母频次，全部 >= k 则整段合法；否则以非法字母为界递归。

default rel

section .bss
g395_s: resq 1

section .text

global longestSubstring
longestSubstring:
    mov     [g395_s], rdi
    mov     edx, esi
    xor     eax, eax
.sl:
    cmp     byte [rdi + rax], 0
    je      .sd
    inc     eax
    jmp     .sl
.sd:
    mov     esi, eax
    xor     edi, edi
    jmp     p395_rec

p395_rec:
    push    rbp
    mov     rbp, rsp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 120

    mov     r12d, edi
    mov     r13d, esi
    mov     r14d, edx

    mov     rdi, rsp
    xor     eax, eax
    mov     ecx, 26
    rep stosd

    mov     r15, [g395_s]
    mov     ebx, r12d
.cl:
    cmp     ebx, r13d
    jge     .cd
    movzx   eax, byte [r15 + rbx]
    sub     eax, 'a'
    inc     dword [rsp + rax*4]
    inc     ebx
    jmp     .cl
.cd:
    xor     ecx, ecx
.chk:
    cmp     ecx, 26
    jge     .allgood
    mov     eax, [rsp + rcx*4]
    test    eax, eax
    jz      .nextc
    cmp     eax, r14d
    jl      .split
.nextc:
    inc     ecx
    jmp     .chk
.allgood:
    mov     eax, r13d
    sub     eax, r12d
    jmp     .out

.split:
    mov     dword [rsp + 104], 0
    mov     ebx, r12d
    mov     [rsp + 108], r12d
.sl2:
    mov     r9d, [rsp + 108]
    cmp     r9d, r13d
    jge     .tail
    movzx   eax, byte [r15 + r9]
    sub     eax, 'a'
    mov     eax, [rsp + rax*4]
    test    eax, eax
    jz      .sep
    cmp     eax, r14d
    jl      .sep
    inc     dword [rsp + 108]
    jmp     .sl2
.sep:
    cmp     r9d, ebx
    jle     .adv
    mov     edi, ebx
    mov     esi, r9d
    mov     edx, r14d
    call    p395_rec
    cmp     eax, [rsp + 104]
    jle     .adv
    mov     [rsp + 104], eax
.adv:
    lea     ebx, [r9 + 1]
    mov     [rsp + 108], ebx
    jmp     .sl2
.tail:
    cmp     r13d, ebx
    jle     .done2
    mov     edi, ebx
    mov     esi, r13d
    mov     edx, r14d
    call    p395_rec
    cmp     eax, [rsp + 104]
    jle     .done2
    mov     [rsp + 104], eax
.done2:
    mov     eax, [rsp + 104]
.out:
    add     rsp, 120
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits