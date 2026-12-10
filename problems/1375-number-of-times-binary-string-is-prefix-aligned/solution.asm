; LeetCode 1375. Number of Times Binary String Is Prefix-Aligned
; int numTimesAllBlue(int* flips, int flipsSize)
;
; 前 i 个灯全亮 <=> 前 i 次翻转的最大编号正好是 i。

section .text
global numTimesAllBlue
numTimesAllBlue:
    xor     eax, eax                  ; 答案
    xor     r8d, r8d                  ; 前缀最大
    xor     ecx, ecx
.l:
    cmp     ecx, esi
    jge     .d
    movsxd  rdx, ecx
    mov     r9d, [rdi + rdx*4]
    cmp     r9d, r8d
    jle     .n
    mov     r8d, r9d
.n:
    lea     edx, [rcx + 1]
    cmp     r8d, edx
    jne     .nx
    inc     eax
.nx:
    inc     ecx
    jmp     .l
.d:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits