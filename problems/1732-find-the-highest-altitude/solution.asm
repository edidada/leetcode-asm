; LeetCode 1732. Find the Highest Altitude
; int largestAltitude(int *gain, int gainSize)
; 从海拔 0 开始累加 gain，过程中记录最大海拔。
;
; System V AMD64 ABI: rdi = gain, esi = gainSize

default rel

section .text
global largestAltitude
largestAltitude:
    xor     eax, eax                ; max altitude
    xor     edx, edx                ; current altitude
    xor     ecx, ecx                ; i = 0

.loop:
    cmp     ecx, esi
    jge     .done
    add     edx, dword [rdi + rcx*4]
    cmp     edx, eax
    cmovg   eax, edx
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
