; LeetCode 228. Summary Ranges
; char **summaryRanges(int *nums, int numsSize, int *returnSize)
;
; 顺序扫描连续段，段首段尾写入静态缓冲区，返回指针数组。

default rel

section .bss
out228: resq 128
buf228: resb 8192

section .text

global summaryRanges
summaryRanges:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    xor     ebx, ebx
    lea     r15, [buf228]
    xor     ebp, ebp
.loop:
    cmp     ebp, r13d
    jge     .done
    mov     r10d, ebp
.scan:
    lea     eax, [r10 + 1]
    cmp     eax, r13d
    jge     .scand
    mov     eax, [r12 + r10*4 + 4]
    mov     edx, [r12 + r10*4]
    inc     edx
    cmp     eax, edx
    jne     .scand
    inc     r10d
    jmp     .scan
.scand:
    lea     rax, [out228]
    mov     [rax + rbx*8], r15
    mov     eax, [r12 + rbp*4]
    call    .wnum
    cmp     r10d, ebp
    je      .single
    mov     byte [r15], 45
    inc     r15
    mov     byte [r15], 62
    inc     r15
    mov     eax, [r12 + r10*4]
    call    .wnum
.single:
    mov     byte [r15], 0
    inc     r15
    inc     ebx
    lea     ebp, [r10 + 1]
    jmp     .loop
.done:
    mov     [r14], ebx
    lea     rax, [out228]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.wnum:
    movsxd  rax, eax
    test    rax, rax
    jns     .d0
    mov     byte [r15], 45
    inc     r15
    neg     rax
.d0:
    mov     r9d, 10
    xor     r8d, r8d
.d1:
    xor     edx, edx
    div     r9
    add     dl, 48
    push    rdx
    inc     r8d
    test    rax, rax
    jnz     .d1
.d2:
    pop     rdx
    mov     [r15], dl
    inc     r15
    dec     r8d
    jnz     .d2
    ret
