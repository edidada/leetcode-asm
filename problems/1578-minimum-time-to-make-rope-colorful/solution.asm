; LeetCode 1578. Minimum Time to Make Rope Colorful
; int minCost(char* colors, int* neededTime, int neededTimeSize)
;
; 每段同色气球里，除耗时最大的那个外都要移除。

section .text
global minCost
minCost:
    push    rbx
    push    r12

    mov     rbx, rdi                 ; colors
    mov     r12, rsi                 ; times
    mov     r8d, edx                 ; n
    xor     r9d, r9d                 ; 答案
    xor     ecx, ecx
.l:
    cmp     ecx, r8d
    jge     .dn
    movsxd  rax, ecx
    movzx   r10d, byte [rbx + rax]   ; 当前颜色
    xor     r11d, r11d               ; 段内总和
    xor     edx, edx                 ; 段内最大
.run:
    cmp     ecx, r8d
    jge     .rund
    movsxd  rax, ecx
    movzx   esi, byte [rbx + rax]
    cmp     esi, r10d
    jne     .rund
    mov     esi, [r12 + rax*4]
    add     r11d, esi
    cmp     esi, edx
    jle     .nom
    mov     edx, esi
.nom:
    inc     ecx
    jmp     .run
.rund:
    sub     r11d, edx
    add     r9d, r11d
    jmp     .l
.dn:
    mov     eax, r9d
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
