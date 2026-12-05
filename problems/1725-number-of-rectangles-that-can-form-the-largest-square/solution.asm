; LeetCode 1725. Number of Rectangles That Can Form the Largest Square
; int countGoodRectangles(int **rectangles, int rectanglesSize,
;                         int *rectanglesColSize)
; 每个矩形能形成的最大正方形边长为 min(w, h)；统计最大边长出现的次数。
;
; System V AMD64 ABI: rdi = rectangles, esi = rectanglesSize,
;                     rdx = rectanglesColSize

default rel

section .text
global countGoodRectangles
countGoodRectangles:
    xor     eax, eax                ; max side
    xor     edx, edx                ; count
    xor     ecx, ecx                ; i = 0

.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8, qword [rdi + rcx*8]
    mov     r9d, dword [r8]
    mov     r10d, dword [r8 + 4]
    cmp     r9d, r10d
    cmovg   r9d, r10d               ; r9d = min(width, height)
    cmp     r9d, eax
    jg      .new_max
    jne     .next
    inc     edx
    jmp     .next

.new_max:
    mov     eax, r9d
    mov     edx, 1

.next:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
