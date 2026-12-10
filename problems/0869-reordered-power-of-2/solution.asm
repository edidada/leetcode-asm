; LeetCode 869. Reordered Power of 2
; bool reorderedPowerOf2(int n)
;
; 数字重排后等价于“十进制各数字出现次数相同”，把 n 的计数和 2^k 的计数逐一比较。

%define MAXD 10

section .bss
align 4
sig:  resd 10
buf:  resd 10

section .text
global reorderedPowerOf2
reorderedPowerOf2:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12d, edi
    lea     rdi, [rel sig]
    xor     eax, eax
    mov     ecx, 10
.clr:
    mov     [rdi], eax
    add     rdi, 4
    dec     ecx
    jnz     .clr

    mov     eax, r12d
.cnt:
    xor     edx, edx
    mov     r8d, 10
    div     r8d
    lea     r9, [rel sig]
    movsxd  rcx, edx
    inc     dword [r9 + rcx*4]
    test    eax, eax
    jnz     .cnt

    mov     r13d, 1             ; 2^k
    xor     ebp, ebp            ; k
.pw:
    cmp     ebp, 31
    jge     .no
    ; 计算 2^k 的数字计数
    lea     rdi, [rel buf]
    xor     eax, eax
    mov     ecx, 10
.clr2:
    mov     [rdi], eax
    add     rdi, 4
    dec     ecx
    jnz     .clr2
    mov     eax, r13d
.cnt2:
    xor     edx, edx
    mov     r8d, 10
    div     r8d
    lea     r9, [rel buf]
    movsxd  rcx, edx
    inc     dword [r9 + rcx*4]
    test    eax, eax
    jnz     .cnt2
    ; 比较
    lea     rsi, [rel sig]
    lea     rdi, [rel buf]
    xor     ecx, ecx
.cmp:
    cmp     ecx, 10
    jge     .yes
    movsxd  rax, ecx
    mov     edx, [rsi + rax*4]
    cmp     edx, [rdi + rax*4]
    jne     .next
    inc     ecx
    jmp     .cmp
.next:
    shl     r13d, 1
    inc     ebp
    jmp     .pw
.yes:
    mov     eax, 1
    jmp     .out
.no:
    xor     eax, eax
.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits