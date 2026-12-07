; LeetCode 3083. Existence of a Substring in a String and Its Reverse
; bool isSubstringPresent(char *s)
; 记录所有长度为 2 的子串；若某个子串的反转也出现过，返回 true。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .bss
align 1
ssp_seen:
    resb    676

section .text
global isSubstringPresent
isSubstringPresent:
    mov     r8, rdi                 ; s
    lea     rdi, [rel ssp_seen]
    xor     eax, eax
    mov     ecx, 676
    rep     stosb                   ; 清空 26 x 26 表

    xor     ecx, ecx
.loop:
    movzx   eax, byte [r8 + rcx]
    test    eax, eax
    jz      .no
    movzx   edx, byte [r8 + rcx + 1]
    test    edx, edx
    jz      .no

    mov     r9d, eax
    sub     r9d, 'a'                ; 第一个字符
    mov     r10d, edx
    sub     r10d, 'a'               ; 第二个字符

    lea     rdi, [rel ssp_seen]
    mov     eax, r9d
    imul    eax, eax, 26
    add     eax, r10d
    mov     byte [rdi + rax], 1     ; 记录当前子串

    mov     eax, r10d
    imul    eax, eax, 26
    add     eax, r9d
    cmp     byte [rdi + rax], 1     ; 反转子串是否出现过
    je      .yes
    inc     ecx
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
