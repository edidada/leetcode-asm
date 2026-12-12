; LeetCode 1619. Mean of Array After Removing Some Elements
; double trimMean(int* arr, int arrSize)

section .text
extern qsort
cmp19:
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

global trimMean
trimMean:
    push    rbx
    push    r12
    push    r13
    sub     rsp, 16

    mov     rbx, rdi
    mov     r12d, esi
    mov     rdi, rbx
    movsxd  rsi, r12d
    mov     edx, 4
    lea     rcx, [rel cmp19]
    call    qsort wrt ..plt

    mov     eax, r12d
    xor     edx, edx
    mov     ecx, 20
    div     ecx
    mov     r13d, eax                ; k
    ; 求和
    xor     r8d, r8d
    mov     ecx, r13d
.l:
    mov     eax, r12d
    sub     eax, r13d
    cmp     ecx, eax
    jge     .d
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    add     r8d, eax
    inc     ecx
    jmp     .l
.d:
    mov     eax, r8d
    cvtsi2sd xmm0, eax
    mov     eax, r12d
    mov     ecx, r13d
    add     ecx, ecx
    sub     eax, ecx
    cvtsi2sd xmm1, eax
    divsd   xmm0, xmm1
    add     rsp, 16
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
