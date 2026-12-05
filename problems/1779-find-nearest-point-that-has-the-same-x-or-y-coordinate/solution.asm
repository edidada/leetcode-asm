; LeetCode 1779. Find Nearest Point That Has the Same X or Y Coordinate
; int nearestValidPoint(int x, int y, int **points, int pointsSize,
;                       int *pointsColSize)
; 遍历所有点，只考虑与 (x, y) 同 x 或同 y 的点，取曼哈顿距离最小者；
; 距离相同时保留下标更小的点。
;
; System V AMD64 ABI: edi = x, esi = y, rdx = points, ecx = pointsSize,
;                     r8 = pointsColSize, 返回值 eax

default rel

section .text
global nearestValidPoint
nearestValidPoint:
    push    r12
    push    r13

    xor     r9d, r9d                ; 下标 i
    mov     r10d, 0x7fffffff        ; 最小距离
    mov     r11d, -1                ; 最小距离对应的下标

.loop:
    cmp     r9d, ecx
    jge     .done
    mov     rax, qword [rdx + r9*8]
    mov     r8d, dword [rax]        ; px
    mov     r12d, dword [rax + 4]   ; py

    cmp     r8d, edi
    je      .valid
    cmp     r12d, esi
    jne     .next

.valid:
    sub     r8d, edi                ; px - x
    mov     r13d, r8d
    neg     r13d
    cmovs   r13d, r8d               ; |px - x|

    sub     r12d, esi               ; py - y
    mov     eax, r12d
    neg     eax
    cmovs   eax, r12d               ; |py - y|

    add     r13d, eax               ; 曼哈顿距离
    cmp     r13d, r10d
    jge     .next                   ; 只有严格更小才更新，保证取最小下标
    mov     r10d, r13d
    mov     r11d, r9d

.next:
    inc     r9d
    jmp     .loop

.done:
    mov     eax, r11d
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
