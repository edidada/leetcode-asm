; LeetCode 904. Fruit Into Baskets
; int totalFruit(int* fruits, int fruitsSize)
;
; 滑动窗口 + 计数表，窗口内水果种类不超过 2。

%define MAXT 100000

section .bss
align 4
cnt: resd MAXT

section .text
global totalFruit
totalFruit:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi

    lea     rdi, [rel cnt]
    xor     eax, eax
    xor     ecx, ecx
.clr:
    cmp     ecx, MAXT
    jge     .clrd
    mov     dword [rdi + rcx*4], 0
    inc     ecx
    jmp     .clr
.clrd:
    xor     r13d, r13d         ; 左边界
    xor     r14d, r14d         ; 种类数
    xor     r15d, r15d         ; 最优
    xor     ebp, ebp           ; 右指针
.slide:
    cmp     ebp, r12d
    jge     .done
    movsxd  rax, ebp
    mov     ecx, [rbx + rax*4] ; 水果种类
    lea     rdi, [rel cnt]
    movsxd  rdx, ecx
    mov     eax, [rdi + rdx*4]
    test    eax, eax
    jnz     .inc
    inc     r14d
.inc:
    inc     dword [rdi + rdx*4]
.trim:
    cmp     r14d, 2
    jle     .upd
    movsxd  rax, r13d
    mov     ecx, [rbx + rax*4]
    lea     rdi, [rel cnt]
    movsxd  rdx, ecx
    dec     dword [rdi + rdx*4]
    cmp     dword [rdi + rdx*4], 0
    jne     .lf
    dec     r14d
.lf:
    inc     r13d
    jmp     .trim
.upd:
    mov     eax, ebp
    sub     eax, r13d
    inc     eax
    cmp     eax, r15d
    jle     .rn
    mov     r15d, eax
.rn:
    inc     ebp
    jmp     .slide
.done:
    mov     eax, r15d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits