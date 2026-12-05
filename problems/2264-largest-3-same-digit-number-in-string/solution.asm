; LeetCode 2264. Largest 3-Same-Digit Number in String
; char *largestGoodInteger(char *num)
; 扫描所有长度为 3 的子串，记录三位相同且数字最大的那个。
;
; System V AMD64 ABI: rdi = num, 返回值 rax

default rel

section .bss
largest_triplet:
    resb 4

section .text
global largestGoodInteger
largestGoodInteger:
    lea     r8, [rel largest_triplet]
    mov     byte [r8], 0            ; 默认返回空字符串
    mov     r9d, -1                 ; 目前最大的相同数字
    xor     ecx, ecx

.loop:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .finish
    mov     dl, byte [rdi + rcx + 1]
    test    dl, dl
    jz      .finish
    mov     r10b, byte [rdi + rcx + 2]
    test    r10b, r10b
    jz      .finish

    cmp     al, dl
    jne     .next
    cmp     al, r10b
    jne     .next

    movzx   eax, al
    sub     eax, '0'
    cmp     eax, r9d
    jle     .next
    mov     r9d, eax                ; 找到更大的三位数
.next:
    inc     ecx
    jmp     .loop

.finish:
    test    r9d, r9d
    js      .empty
    add     r9b, '0'
    mov     byte [r8], r9b
    mov     byte [r8 + 1], r9b
    mov     byte [r8 + 2], r9b
    mov     byte [r8 + 3], 0
    jmp     .ret
.empty:
    mov     byte [r8], 0
.ret:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
