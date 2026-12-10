; LeetCode 1465. Maximum Area of a Piece of Cake
; int maxArea(int h, int w, int* horizontalCuts, int horizontalCutsSize,
;             int* verticalCuts, int verticalCutsSize)
;
; 把横纵切线排序，各自取最大间隔（含边界 0 与 h/w），相乘取模。

section .rodata
mod65: dq 1000000007

section .text
extern qsort
cmp65:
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

global maxArea
maxArea:
    push    rbp
    mov     rbp, rsp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 48

    mov     [rsp], edi               ; h
    mov     [rsp+4], esi             ; w
    mov     [rsp+8], rdx             ; hcuts
    mov     [rsp+16], ecx            ; hsize
    mov     [rsp+24], r8             ; vcuts
    mov     [rsp+32], r9d            ; vsize

    mov     rdi, rdx
    movsxd  rsi, ecx
    mov     edx, 4
    lea     rcx, [rel cmp65]
    call    qsort wrt ..plt

    mov     rdi, [rsp+24]
    movsxd  rsi, dword [rsp+32]
    mov     edx, 4
    lea     rcx, [rel cmp65]
    call    qsort wrt ..plt

    ; 横向最大间隔
    mov     rbx, [rsp+8]
    mov     r12d, [rsp+16]
    xor     r13d, r13d               ; prev
    xor     r14d, r14d               ; best
    xor     ecx, ecx
.gh:
    cmp     ecx, r12d
    jge     .ghd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    mov     edx, eax
    sub     edx, r13d
    cmp     edx, r14d
    jle     .ghn
    mov     r14d, edx
.ghn:
    mov     r13d, eax
    inc     ecx
    jmp     .gh
.ghd:
    mov     eax, [rsp]
    sub     eax, r13d
    cmp     eax, r14d
    jle     .hv
    mov     r14d, eax
.hv:
    ; 纵向最大间隔
    mov     rbx, [rsp+24]
    mov     r12d, [rsp+32]
    xor     r13d, r13d
    xor     r15d, r15d
    xor     ecx, ecx
.gv:
    cmp     ecx, r12d
    jge     .gvd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    mov     edx, eax
    sub     edx, r13d
    cmp     edx, r15d
    jle     .gvn
    mov     r15d, edx
.gvn:
    mov     r13d, eax
    inc     ecx
    jmp     .gv
.gvd:
    mov     eax, [rsp+4]
    sub     eax, r13d
    cmp     eax, r15d
    jle     .mul
    mov     r15d, eax
.mul:
    mov     rax, r14
    imul    rax, r15
    mov     rcx, [rel mod65]
    xor     edx, edx
    div     rcx
    mov     rax, rdx
    add     rsp, 48
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
