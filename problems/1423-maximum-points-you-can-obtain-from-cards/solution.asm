; LeetCode 1423. Maximum Points You Can Obtain from Cards
; int maxScore(int *cardPoints, int cardPointsSize, int k)
; 先取前 k 张，再逐次用右边的牌替换左边的牌，过程中记录最大值。
;
; System V AMD64 ABI: rdi = cardPoints, esi = cardPointsSize, edx = k

default rel

section .text
global maxScore
maxScore:
    xor     r8d, r8d                ; 当前窗口和
    xor     ecx, ecx
.sum_first:
    cmp     ecx, edx
    jge     .slide_init
    add     r8d, dword [rdi + rcx*4]
    inc     ecx
    jmp     .sum_first

.slide_init:
    mov     r9d, r8d                ; best = 前 k 张之和
    mov     ecx, 1                  ; i = 1
.slide:
    cmp     ecx, edx
    jg      .done
    mov     eax, esi
    sub     eax, ecx                ; n - i
    add     r8d, dword [rdi + rax*4]
    mov     eax, edx
    sub     eax, ecx                ; k - i
    sub     r8d, dword [rdi + rax*4]
    cmp     r8d, r9d
    jle     .next
    mov     r9d, r8d
.next:
    inc     ecx
    jmp     .slide

.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
