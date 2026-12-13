; LeetCode 443. String Compression
; int compress(char *chars, int charsSize)
;
; 原地双指针：读指针找字符连续段，写指针输出字符本身与（长度>1 时的）十进制位。

default rel

section .bss
align 1
dig443: resb 16

section .text

global compress
compress:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi

    xor     ebx, ebx          ; 读
    xor     ebp, ebp          ; 写
.read:
    cmp     ebx, r13d
    jge     .done
    movsx   r14d, byte [r12 + rbx]
    mov     r15d, ebx
.scan:
    cmp     r15d, r13d
    jge     .scan_done
    movsx   eax, byte [r12 + r15]
    cmp     eax, r14d
    jne     .scan_done
    inc     r15d
    jmp     .scan
.scan_done:
    mov     eax, ebp
    movsxd  rax, eax
    mov     [r12 + rax], r14b
    inc     ebp
    mov     eax, r15d
    sub     eax, ebx
    cmp     eax, 1
    jle     .advance
    lea     rdi, [rel dig443]
    xor     ecx, ecx
.tod:
    xor     edx, edx
    mov     r8d, 10
    div     r8d
    add     dl, '0'
    mov     [rdi + rcx], dl
    inc     ecx
    test    eax, eax
    jnz     .tod
    dec     ecx
.out:
    cmp     ecx, 0
    jl      .advance
    movsx   eax, byte [rdi + rcx]
    mov     edx, ebp
    movsxd  rdx, edx
    mov     [r12 + rdx], al
    inc     ebp
    dec     ecx
    jmp     .out
.advance:
    mov     ebx, r15d
    jmp     .read
.done:
    mov     eax, ebp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret