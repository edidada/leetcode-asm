; LeetCode 179. Largest Number
; char *largestNumber(int *nums, int numsSize)
;
; 全部转成字符串，按 a+b > b+a 的字典序排序后拼接；全 0 时返回 "0"。

default rel

section .bss
align 8
strs179: resb 100*12
ptrs179: resq 100
ab179:   resb 32
ba179:   resb 32
out179:  resb 1300

section .text

extern qsort

global largestNumber
largestNumber:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [strs179]
    xor     ebx, ebx
.mk:
    cmp     ebx, r13d
    jge     .mkd
    mov     eax, [r12 + rbx*4]
    mov     ecx, ebx
    imul    ecx, ecx, 12
    lea     r8, [r14 + rcx]
    mov     byte [r8 + 11], 0
    mov     r9d, 11
    test    eax, eax
    jnz     .md
    mov     byte [r8], 48
    mov     byte [r8 + 1], 0
    jmp     .mkn
.md:
    mov     r10d, 10
.dg:
    xor     edx, edx
    div     r10d
    add     dl, 48
    dec     r9d
    mov     [r8 + r9], dl
    test    eax, eax
    jnz     .dg
    xor     ecx, ecx
.mv:
    cmp     r9d, 11
    jge     .mvd
    mov     al, [r8 + r9]
    mov     [r8 + rcx], al
    inc     r9d
    inc     ecx
    jmp     .mv
.mvd:
    mov     byte [r8 + rcx], 0
.mkn:
    lea     rdx, [ptrs179]
    mov     rcx, rbx
    mov     [rdx + rcx*8], r8
    inc     ebx
    jmp     .mk
.mkd:
    lea     rdi, [ptrs179]
    mov     rsi, r13
    mov     edx, 8
    lea     rcx, [cmp_big]
    call    qsort wrt ..plt
    lea     r14, [out179]
    xor     ebx, ebx
    xor     ebp, ebp
.cat:
    cmp     ebp, r13d
    jge     .catd
    lea     rdx, [ptrs179]
    mov     r8, [rdx + rbp*8]
.cp:
    mov     al, [r8]
    test    al, al
    jz      .cpd
    mov     [r14 + rbx], al
    inc     r8
    inc     ebx
    jmp     .cp
.cpd:
    inc     ebp
    jmp     .cat
.catd:
    mov     byte [r14 + rbx], 0
    cmp     byte [r14], 48
    jne     .fin
    mov     byte [r14 + 1], 0
.fin:
    mov     rax, r14
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

cmp_big:
    mov     r8, [rdi]
    mov     r9, [rsi]
    lea     r10, [ab179]
    mov     rcx, r8
.a1:
    mov     al, [rcx]
    test    al, al
    jz      .a1d
    mov     [r10], al
    inc     r10
    inc     rcx
    jmp     .a1
.a1d:
    mov     rcx, r9
.a2:
    mov     al, [rcx]
    test    al, al
    jz      .a2d
    mov     [r10], al
    inc     r10
    inc     rcx
    jmp     .a2
.a2d:
    mov     byte [r10], 0
    lea     r11, [ba179]
    mov     rcx, r9
.b1:
    mov     al, [rcx]
    test    al, al
    jz      .b1d
    mov     [r11], al
    inc     r11
    inc     rcx
    jmp     .b1
.b1d:
    mov     rcx, r8
.b2:
    mov     al, [rcx]
    test    al, al
    jz      .b2d
    mov     [r11], al
    inc     r11
    inc     rcx
    jmp     .b2
.b2d:
    mov     byte [r11], 0
    lea     r10, [ab179]
    lea     r11, [ba179]
    xor     ecx, ecx
.k:
    mov     al, [r10 + rcx]
    mov     dl, [r11 + rcx]
    cmp     al, dl
    jl      .less
    jg      .more
    test    al, al
    jz      .same
    inc     ecx
    jmp     .k
.less:
    mov     eax, 1
    ret
.more:
    mov     eax, -1
    ret
.same:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits