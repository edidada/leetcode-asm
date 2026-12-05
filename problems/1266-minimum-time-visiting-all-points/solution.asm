; LeetCode 1266. Minimum Time Visiting All Points
; int minTimeToVisitAllPoints(int **points, int pointsSize, int *pointsColSize)
; 两点之间的最短时间为 max(|dx|, |dy|)，累加相邻点即可。
;
; System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize

default rel

section .text
global minTimeToVisitAllPoints
minTimeToVisitAllPoints:
    mov     r8, qword [rdi]         ; 上一个点
    xor     r9d, r9d                ; 结果
    mov     r10d, 1                 ; 点下标

.loop:
    cmp     r10d, esi
    jge     .done
    mov     r11, qword [rdi + r10*8]    ; 当前点

    mov     eax, dword [r11]
    mov     ecx, dword [r11 + 4]
    sub     eax, dword [r8]         ; dx
    sub     ecx, dword [r8 + 4]     ; dy

    mov     edx, eax
    sar     edx, 31
    xor     eax, edx
    sub     eax, edx                ; |dx|

    mov     edx, ecx
    sar     edx, 31
    xor     ecx, edx
    sub     ecx, edx                ; |dy|

    cmp     eax, ecx
    jge     .add_dx
    add     r9d, ecx
    jmp     .next
.add_dx:
    add     r9d, eax

.next:
    mov     r8, r11
    inc     r10d
    jmp     .loop

.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
