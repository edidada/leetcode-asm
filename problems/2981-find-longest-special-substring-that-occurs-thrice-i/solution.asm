; LeetCode 2981. Find Longest Special Substring That Occurs Thrice I
; int maximumLength(char* s)
;
default rel

section .text
global maximumLength
maximumLength:
    push    rbx
    push    r12
    push    r13
    xor     r10d, r10d
.len:
    movsxd  r11, r10d
    cmp     byte [rdi + r11], 0
    je      .lend
    inc     r10d
    jmp     .len
.lend:
    mov     r9d, r10d
.L:
    cmp     r9d, 1
    jl      .none
    mov     r11d, r10d
    sub     r11d, r9d
    xor     r8d, r8d
.i:
    cmp     r8d, r11d
    jg      .nextL
    movsxd  rax, r8d
    movzx   ecx, byte [rdi + rax]
    mov     edx, 1
.c1:
    cmp     edx, r9d
    jge     .cnt
    mov     eax, r8d
    add     eax, edx
    cdqe
    cmp     cl, [rdi + rax]
    jne     .iadv
    inc     edx
    jmp     .c1
.cnt:
    xor     r12d, r12d
    xor     ebx, ebx
.cb:
    cmp     ebx, r11d
    jg      .cbd
    xor     edx, edx
.cc:
    cmp     edx, r9d
    jge     .hit
    mov     eax, ebx
    add     eax, edx
    cdqe
    movzx   r13d, byte [rdi + rax]
    mov     eax, r8d
    add     eax, edx
    cdqe
    movzx   eax, byte [rdi + rax]
    cmp     eax, r13d
    jne     .cbnext
    inc     edx
    jmp     .cc
.hit:
    inc     r12d
    cmp     r12d, 3
    jl      .cbnext
    mov     eax, r9d
    jmp     .ret
.cbnext:
    inc     ebx
    jmp     .cb
.cbd:
.iadv:
    inc     r8d
    jmp     .i
.nextL:
    dec     r9d
    jmp     .L
.none:
    mov     eax, -1
.ret:
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
