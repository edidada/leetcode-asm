; LeetCode 3000. Maximum Area of Longest Diagonal Rectangle
; int areaOfMaxDiagonal(int **dimensions, int dimensionsSize,
;                       int *dimensionsColSize)
; 对角线平方 d2 = w^2 + h^2。先选 d2 最大的矩形；d2 相同时选面积最大的。
;
; System V AMD64 ABI: rdi = dimensions, esi = dimensionsSize,
;                      rdx = dimensionsColSize

default rel

section .text
global areaOfMaxDiagonal
areaOfMaxDiagonal:
    xor     eax, eax                ; best area
    xor     r9d, r9d                ; best d2
    xor     ecx, ecx                ; index
.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8, [rdi + rcx*8]       ; dimensions[i]
    mov     r10d, dword [r8]        ; width
    mov     r11d, dword [r8 + 4]    ; height

    mov     edx, r10d
    imul    edx, r10d
    mov     r8d, r11d
    imul    r8d, r11d
    add     edx, r8d                ; d2 = w^2 + h^2

    cmp     edx, r9d
    jg      .better
    jne     .next
    ; d2 相同，比较面积
    mov     r8d, r10d
    imul    r8d, r11d
    cmp     r8d, eax
    jle     .next
    mov     eax, r8d
    jmp     .next

.better:
    mov     r9d, edx
    mov     eax, r10d
    imul    eax, r11d
.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
