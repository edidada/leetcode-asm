; LeetCode 717. 1-bit and 2-bit Characters
; bool isOneBitCharacter(int *bits, int bitsSize)
; 从前往后按编码规则跳转，判断最后一个字符是否单独作为一个 1-bit 0。
;
; System V AMD64 ABI: rdi = bits, esi = bitsSize, 返回值 al

default rel

section .text
global isOneBitCharacter
isOneBitCharacter:
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .false
    lea     edx, [rsi - 1]
    cmp     ecx, edx
    jne     .not_last
    cmp     dword [rdi + rcx*4], 0
    sete    al
    movzx   eax, al
    ret

.not_last:
    cmp     dword [rdi + rcx*4], 1
    je      .two_bit
    inc     ecx
    jmp     .loop

.two_bit:
    add     ecx, 2
    jmp     .loop

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
