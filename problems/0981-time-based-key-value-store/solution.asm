; LeetCode 981. Time Based Key-Value Store
; TimeMap* timeMapCreate(); void timeMapSet(TimeMap*, char* key, char* value, int ts);
; char* timeMapGet(TimeMap*, char* key, int ts); void timeMapFree(TimeMap*);
;
; 结构：[0] 条目数，之后每条 24 字节（key 指针 8、value 指针 8、时间戳 4、填充 4）。
; Set 直接追加；Get 线性扫描同名 key，取时间戳不超过查询值的最大值。

extern malloc
extern free

%define NENT 8192
%define ESZ  24

section .rodata
empty: db 0

section .text
global timeMapCreate
global timeMapSet
global timeMapGet
global timeMapFree

timeMapCreate:
    sub     rsp, 8
    mov     edi, 8 + NENT*ESZ
    call    malloc wrt ..plt
    mov     dword [rax], 0
    add     rsp, 8
    ret

timeMapSet:
    mov     eax, [rdi]
    cmp     eax, NENT
    jge     .done
    movsxd  r8, eax
    imul    r8, r8, ESZ
    add     r8, rdi
    mov     [r8 + 8], rsi
    mov     [r8 + 16], rdx
    mov     [r8 + 24], ecx
    inc     eax
    mov     [rdi], eax
.done:
    ret

timeMapGet:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     rbp, rsi
    mov     r12d, edx
    mov     r13d, -1
    xor     r14d, r14d
    xor     r15d, r15d
    mov     r11d, [rbx]
.loop:
    cmp     r15d, r11d
    jge     .done
    movsxd  rax, r15d
    imul    rax, rax, ESZ
    lea     rdx, [rbx + rax]
    mov     rsi, [rdx + 8]
    mov     rcx, rbp
.cmp:
    mov     al, [rsi]
    cmp     al, [rcx]
    jne     .next
    test    al, al
    je      .eq
    inc     rsi
    inc     rcx
    jmp     .cmp
.eq:
    mov     eax, [rdx + 24]
    cmp     eax, r12d
    jg      .next
    cmp     eax, r13d
    jle     .next
    mov     r13d, eax
    mov     r14, [rdx + 16]
.next:
    inc     r15d
    jmp     .loop
.done:
    mov     rax, r14
    cmp     r13d, -1
    jne     .out
    lea     rax, [rel empty]
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

timeMapFree:
    sub     rsp, 8
    call    free wrt ..plt
    add     rsp, 8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits