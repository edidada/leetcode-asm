; LeetCode 941. Valid Mountain Array
; bool validMountainArray(int *arr, int arrSize)
; 先严格上升，再严格下降，且两端都要有坡。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 al

default rel

section .text
global validMountainArray
validMountainArray:
    cmp     esi, 3
    jl      .false
    xor     ecx, ecx

.climb:
    lea     edx, [rcx + 1]
    cmp     edx, esi
    jge     .false
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, dword [rdi + rdx*4]
    jge     .peak
    inc     ecx
    jmp     .climb

.peak:
    test    ecx, ecx
    jz      .false
    lea     edx, [rsi - 1]
    cmp     ecx, edx
    je      .false

.descent:
    lea     edx, [rcx + 1]
    cmp     edx, esi
    jge     .check_end
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, dword [rdi + rdx*4]
    jle     .false
    inc     ecx
    jmp     .descent

.check_end:
    lea     edx, [rsi - 1]
    cmp     ecx, edx
    sete    al
    movzx   eax, al
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
