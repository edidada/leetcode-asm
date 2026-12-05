; LeetCode 1629. Slowest Key
; char slowestKey(int *releaseTimes, int releaseTimesSize, char *keysPressed)
; 计算每次按键的持续时间，维护最大持续时间；时间相同时取字典序更大的键。
;
; System V AMD64 ABI: rdi = releaseTimes, esi = size, rdx = keysPressed

default rel

section .text
global slowestKey
slowestKey:
    mov     r11d, -1                ; max duration
    xor     r8d, r8d                ; previous release time
    xor     ecx, ecx                ; i = 0
    xor     r10d, r10d              ; best key

.loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx*4] ; current release time
    mov     r9d, eax
    sub     r9d, r8d                ; duration
    mov     r8d, eax
    movzx   eax, byte [rdx + rcx]   ; current key
    cmp     r9d, r11d
    jg      .update
    jl      .next
    cmp     eax, r10d
    jle     .next

.update:
    mov     r11d, r9d
    mov     r10d, eax

.next:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
