; LeetCode 223. Rectangle Area
; int computeArea(int ax1, int ay1, int ax2, int ay2,
;                 int bx1, int by1, int bx2, int by2)
; 面积和减交叠。第 7、8 个参数在栈上。
;
; System V AMD64 ABI: edi esi edx ecx r8d r9d = ax1 ay1 ax2 ay2 bx1 by1
; [rsp+8] = bx2, [rsp+16] = by2

default rel

section .text
global computeArea
computeArea:
    push    rbx
    mov     r11d, edx
    sub     r11d, edi           ; w1
    mov     ebx, ecx
    sub     ebx, esi            ; h1
    imul    r11d, ebx           ; areaA
    mov     eax, dword [rsp + 16]
    sub     eax, r8d            ; w2
    mov     ebx, dword [rsp + 24]
    sub     ebx, r9d            ; h2
    imul    eax, ebx            ; areaB
    add     r11d, eax           ; total = areaA + areaB
    ; overlap width = min(ax2,bx2) - max(ax1,bx1)
    mov     eax, edx
    cmp     eax, dword [rsp + 16]
    jle     .m1
    mov     eax, dword [rsp + 16]
.m1:
    mov     ebx, edi
    cmp     ebx, r8d
    jge     .m2
    mov     ebx, r8d
.m2:
    sub     eax, ebx
    jle     .done
    ; overlap height = min(ay2,by2) - max(ay1,by1)
    mov     ebx, ecx
    cmp     ebx, dword [rsp + 24]
    jle     .m3
    mov     ebx, dword [rsp + 24]
.m3:
    mov     edi, esi
    cmp     edi, r9d
    jge     .m4
    mov     edi, r9d
.m4:
    sub     ebx, edi
    jle     .done
    imul    eax, ebx
    sub     r11d, eax
.done:
    mov     eax, r11d
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
