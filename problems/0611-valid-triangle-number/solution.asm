; LeetCode 611. Valid Triangle Number
; int triangleNumber(int *nums, int numsSize)
; 升序排序后固定最长边，双指针统计满足 a+b>c 的组合数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global triangleNumber
triangleNumber:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    cmp     r13d, 3
    jl      .zero
    mov     ebx, 1
.sort:
    cmp     ebx, r13d
    jge     .sorted
    mov     r14d, [r12 + rbx*4]
    mov     r15d, ebx
    dec     r15d
.sinner:
    test    r15d, r15d
    js      .splace
    mov     eax, [r12 + r15*4]
    cmp     eax, r14d
    jle     .splace
    mov     [r12 + r15*4 + 4], eax
    dec     r15d
    jmp     .sinner
.splace:
    inc     r15d
    mov     [r12 + r15*4], r14d
    inc     ebx
    jmp     .sort
.sorted:
    xor     eax, eax                ; 计数
    mov     ebx, r13d
    dec     ebx                     ; k
.kloop:
    cmp     ebx, 2
    jl      .done
    xor     r14d, r14d              ; i
    mov     r15d, ebx
    dec     r15d                    ; j
.pair:
    cmp     r14d, r15d
    jge     .knext
    mov     ecx, [r12 + r14*4]
    add     ecx, [r12 + r15*4]
    cmp     ecx, [r12 + rbx*4]
    jle     .iup
    mov     ecx, r15d
    sub     ecx, r14d
    add     eax, ecx
    dec     r15d
    jmp     .pair
.iup:
    inc     r14d
    jmp     .pair
.knext:
    dec     ebx
    jmp     .kloop
.zero:
    xor     eax, eax
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits