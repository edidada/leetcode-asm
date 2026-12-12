; LeetCode 2904. Shortest and Lexicographically Smallest Beautiful String
; char* shortestBeautifulSubstring(char* s, int k)
;
default rel

section .bss
out9b:  resb 128

section .text
global shortestBeautifulSubstring
shortestBeautifulSubstring:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi                ; s
    mov     r12d, esi               ; k
    xor     r13d, r13d
.len:
    cmp     byte [rbx + r13], 0
    je      .lend
    inc     r13d
    jmp     .len
.lend:
    xor     r14d, r14d              ; best_len
    xor     r15d, r15d              ; best_start
    xor     r9d, r9d                ; i
.ol:
    cmp     r9d, r13d
    jge     .old
    xor     r8d, r8d                ; 1 的个数
    mov     r10d, r9d               ; j
.il:
    cmp     r10d, r13d
    jge     .nexti
    movsxd  rax, r10d
    cmp     byte [rbx + rax], '1'
    jne     .chk1
    inc     r8d
.chk1:
    cmp     r8d, r12d
    jl      .inxt
    jg      .inxt
    mov     eax, r10d
    sub     eax, r9d
    inc     eax                     ; 候选长度
    test    r14d, r14d
    jz      .take
    cmp     eax, r14d
    jl      .take
    jg      .inxt
    mov     r11d, eax
    xor     ecx, ecx
.lx:
    cmp     ecx, r11d
    jge     .inxt
    lea     edx, [r9d + ecx]
    movsxd  rdx, edx
    movzx   edi, byte [rbx + rdx]
    lea     edx, [r15d + ecx]
    movsxd  rdx, edx
    movzx   esi, byte [rbx + rdx]
    cmp     edi, esi
    jl      .take2
    jg      .inxt
    inc     ecx
    jmp     .lx
.take2:
    mov     eax, r11d
.take:
    mov     r14d, eax
    mov     r15d, r9d
.inxt:
    inc     r10d
    jmp     .il
.nexti:
    inc     r9d
    jmp     .ol
.old:
    lea     rdi, [rel out9b]
    test    r14d, r14d
    jz      .empty
    xor     ecx, ecx
.cp:
    cmp     ecx, r14d
    jge     .cpd
    lea     eax, [r15d + ecx]
    cdqe
    mov     al, [rbx + rax]
    mov     [rdi + rcx], al
    inc     ecx
    jmp     .cp
.cpd:
    mov     byte [rdi + rcx], 0
    mov     rax, rdi
    jmp     .ret
.empty:
    mov     byte [rdi], 0
    mov     rax, rdi
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
