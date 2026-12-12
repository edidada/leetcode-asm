; LeetCode 1637. Widest Vertical Area Between Two Points Containing No Points
; int maxWidthOfVerticalArea(int** points, int pointsSize, int* pointsColSize)

section .bss
xs37: resd 100005

section .text
extern qsort
cmp37:
    mov     eax, [rdi]
    mov     edx, [rsi]
    cmp     eax, edx
    jl      .lt
    jg      .gt
    xor     eax, eax
    ret
.lt:
    mov     eax, -1
    ret
.gt:
    mov     eax, 1
    ret

global maxWidthOfVerticalArea
maxWidthOfVerticalArea:
    push    rbx
    push    r12
    push    r13
    sub     rsp, 16

    mov     rbx, rdi
    mov     r12d, esi
    lea     r13, [rel xs37]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cpd
    movsxd  rax, ecx
    mov     rdx, [rbx + rax*8]
    mov     eax, [rdx]
    movsxd  rdx, ecx
    mov     [r13 + rdx*4], eax
    inc     ecx
    jmp     .cp
.cpd:
    mov     rdi, r13
    movsxd  rsi, r12d
    mov     edx, 4
    lea     rcx, [rel cmp37]
    call    qsort wrt ..plt
    xor     r8d, r8d                 ; 最大间隔
    mov     ecx, 1
.l:
    cmp     ecx, r12d
    jge     .d
    movsxd  rax, ecx
    mov     eax, [r13 + rax*4]
    mov     edx, ecx
    dec     edx
    movsxd  rdx, edx
    sub     eax, [r13 + rdx*4]
    cmp     eax, r8d
    jle     .n
    mov     r8d, eax
.n:
    inc     ecx
    jmp     .l
.d:
    mov     eax, r8d
    add     rsp, 16
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
