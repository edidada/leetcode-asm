; LeetCode 2078. Two Furthest Houses With Different Colors
; int maxDistance(int *colors, int colorsSize)
; 最远距离一定涉及端点：分别以最后一个颜色和第一个颜色为基准，
; 从两端向中间扫描，取与基准颜色不同的最远距离。
;
; System V AMD64 ABI: rdi = colors, esi = colorsSize, 返回值 eax

default rel

section .text
global maxDistance
maxDistance:
    mov     eax, esi
    dec     eax                     ; n - 1
    mov     r8d, dword [rdi + rax*4] ; 最后一个房子的颜色
    xor     r9d, r9d                ; 最大距离
    xor     ecx, ecx

.l1:
    cmp     ecx, esi
    jge     .second
    mov     edx, dword [rdi + rcx*4]
    cmp     edx, r8d
    je      .n1
    mov     r10d, eax
    sub     r10d, ecx               ; 到最后一个房子的距离
    cmp     r10d, r9d
    jle     .n1
    mov     r9d, r10d
.n1:
    inc     ecx
    jmp     .l1

.second:
    mov     r8d, dword [rdi]        ; 第一个房子的颜色
    mov     ecx, eax                ; j = n - 1
.l2:
    test    ecx, ecx
    js      .done
    mov     edx, dword [rdi + rcx*4]
    cmp     edx, r8d
    je      .n2
    cmp     ecx, r9d
    jle     .n2
    mov     r9d, ecx                ; 到第一个房子的距离
.n2:
    dec     ecx
    jmp     .l2

.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
