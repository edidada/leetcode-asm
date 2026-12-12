; LeetCode 1401. Circle and Rectangle Overlapping
; bool checkOverlap(int radius, int xCenter, int yCenter, int x1, int y1, int x2, int y2)
;
; 圆心到矩形的最近距离 <= 半径即相交（全部用整数平方比较）。

section .text
global checkOverlap
checkOverlap:
    ; edi=r esi=cx edx=cy ecx=x1 r8d=y1 r9d=x2, [rsp+8]=y2
    mov     eax, esi                  ; dx
    cmp     eax, ecx
    jl      .dxlo
    cmp     eax, r9d
    jg      .dxhi
    xor     eax, eax
    jmp     .dy
.dxlo:
    sub     eax, ecx
    jmp     .dy
.dxhi:
    sub     eax, r9d
.dy:
    mov     r10d, edx                 ; dy
    mov     r11d, [rsp + 8]
    cmp     r10d, r8d
    jl      .dylo
    cmp     r10d, r11d
    jg      .dyhi
    xor     r10d, r10d
    jmp     .cmp
.dylo:
    sub     r10d, r8d
    jmp     .cmp
.dyhi:
    sub     r10d, r11d
.cmp:
    imul    eax, eax
    imul    r10d, r10d
    add     eax, r10d
    imul    edi, edi
    cmp     eax, edi
    jg      .no
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
