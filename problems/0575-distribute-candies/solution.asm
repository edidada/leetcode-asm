; LeetCode 575. Distribute Candies
; int distributeCandies(int *candyType, int candyTypeSize)
; 排序后统计不同种类数，答案取 min(种类数, n/2)。

default rel

extern qsort

section .text

cmp575:
    mov     eax, [rdi]
    sub     eax, [rsi]
    ret

global distributeCandies
distributeCandies:
    push    rbx
    push    r12
    push    r13
    sub     rsp, 8

    mov     r12, rdi
    mov     r13d, esi

    mov     rdi, r12
    movsxd  rsi, r13d
    mov     edx, 4
    lea     rcx, [rel cmp575]
    call    qsort wrt ..plt

    mov     eax, 1                   ; 种类数（n >= 1）
    mov     ecx, 1
.count:
    cmp     ecx, r13d
    jge     .countd
    movsxd  rdx, ecx
    mov     r8d, [r12 + rdx*4]
    lea     edx, [rcx - 1]
    movsxd  rdx, edx
    cmp     r8d, [r12 + rdx*4]
    je      .next
    inc     eax
.next:
    inc     ecx
    jmp     .count
.countd:
    mov     ecx, r13d
    sar     ecx, 1
    cmp     eax, ecx
    jle     .ret
    mov     eax, ecx
.ret:
    add     rsp, 8
    pop     r13
    pop     r12
    pop     rbx
    ret