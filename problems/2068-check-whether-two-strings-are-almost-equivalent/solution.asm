; LeetCode 2068. Check Whether Two Strings are Almost Equivalent
; bool checkAlmostEquivalent(char *word1, char *word2)
; 统计两个字符串的字符频次差，任意字母的差值绝对值都不超过 3 即为真。
;
; System V AMD64 ABI: rdi = word1, rsi = word2, 返回值 eax (0/1)

default rel

section .text
global checkAlmostEquivalent
checkAlmostEquivalent:
    sub     rsp, 128
    mov     r9, rdi                 ; word1
    mov     r10, rsi                ; word2
    mov     r8, rsp                 ; diff[26]
    xor     eax, eax
    mov     ecx, 32
    mov     rdi, r8
    rep stosd                       ; 清零 128 字节

    mov     rdi, r9
.l1:
    movzx   eax, byte [rdi]
    test    al, al
    jz      .second
    sub     eax, 'a'
    inc     dword [r8 + rax*4]
    inc     rdi
    jmp     .l1

.second:
    mov     rdi, r10
.l2:
    movzx   eax, byte [rdi]
    test    al, al
    jz      .check
    sub     eax, 'a'
    dec     dword [r8 + rax*4]
    inc     rdi
    jmp     .l2

.check:
    xor     ecx, ecx
.chk_loop:
    cmp     ecx, 26
    jge     .yes
    mov     eax, dword [r8 + rcx*4]
    mov     edx, eax
    sar     edx, 31
    xor     eax, edx
    sub     eax, edx                ; |diff|
    cmp     eax, 3
    jg      .no
    inc     ecx
    jmp     .chk_loop

.yes:
    mov     eax, 1
    add     rsp, 128
    ret
.no:
    xor     eax, eax
    add     rsp, 128
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
