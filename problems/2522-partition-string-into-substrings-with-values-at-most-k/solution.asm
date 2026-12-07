; LeetCode 2522. Partition String Into Substrings With Values at Most K
; int minimumPartition(char *s, int k)
; 贪心：从左到右尽可能延长当前子串，直到再加入一位就会超过 k。
; 若某一位数字本身就大于 k，则无解，返回 -1。
;
; System V AMD64 ABI: rdi = s, esi = k, 返回值 eax

default rel

section .text
global minimumPartition
minimumPartition:
    mov     esi, esi                ; 清除高 32 位
    xor     eax, eax                ; number of completed chunks
    xor     ecx, ecx                ; index
    xor     r8d, r8d                ; current numeric value

.loop:
    movzx   edx, byte [rdi + rcx]
    test    dl, dl
    jz      .done
    sub     edx, '0'
    cmp     edx, esi
    jg      .fail
    imul    r8, r8, 10
    add     r8, rdx
    cmp     r8, rsi
    jle     .next
    inc     eax                     ; 开始新的子串
    mov     r8, rdx
.next:
    inc     ecx
    jmp     .loop

.done:
    test    ecx, ecx
    jz      .ret
    inc     eax
.ret:
    ret
.fail:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
