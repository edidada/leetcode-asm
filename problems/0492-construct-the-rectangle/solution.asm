; LeetCode 492. Construct the Rectangle
; int *constructRectangle(int area, int *returnSize)
; 从 floor(sqrt(area)) 向下找第一个能整除 area 的宽度。
;
; System V AMD64 ABI: edi = area, rsi = returnSize, 返回值 rax

default rel

section .bss
align 4
rectangle_result:
    resd 2

section .text
global constructRectangle
constructRectangle:
    lea     r8, [rel rectangle_result]
    mov     dword [rsi], 2
    xor     ecx, ecx                ; candidate width

.sqrt:
    lea     edx, [rcx + 1]
    mov     eax, edx
    imul    eax, edx
    cmp     eax, edi
    jg      .search
    mov     ecx, edx
    jmp     .sqrt

.search:
    mov     eax, edi
    xor     edx, edx
    div     ecx
    test    edx, edx
    jz      .found
    dec     ecx
    jmp     .search

.found:
    mov     dword [r8], eax         ; W
    mov     dword [r8 + 4], ecx     ; L
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
