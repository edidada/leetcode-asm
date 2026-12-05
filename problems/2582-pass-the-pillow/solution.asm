; LeetCode 2582. Pass the Pillow
; int passThePillow(int n, int time)
; 一个完整往返周期为 2*(n-1)。取余后判断处于正向还是反向。
;
; System V AMD64 ABI: edi = n, esi = time, 返回值 eax

default rel

section .text
global passThePillow
passThePillow:
    mov     eax, 1
    cmp     edi, 1
    je      .done

    lea     r8d, [rdi - 1]
    add     r8d, r8d                ; cycle = 2 * (n - 1)
    mov     eax, esi
    xor     edx, edx
    div     r8d                     ; edx = time % cycle
    mov     ecx, edx

    cmp     ecx, edi
    jl      .forward
    mov     eax, r8d
    sub     eax, ecx
    inc     eax
    ret

.forward:
    lea     eax, [rcx + 1]
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
