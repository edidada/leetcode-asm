; LeetCode 506. Relative Ranks
; char **findRelativeRanks(int *score, int scoreSize, int *returnSize)
;
; 名次 = 1 + 比它大的元素个数；前三名返回奖牌字符串，其余返回数字字符串。

default rel

section .rodata
g506: db "Gold Medal", 0
s506: db "Silver Medal", 0
b506: db "Bronze Medal", 0

section .bss
out506: resq 10000
buf506: resb 100000

section .text

global findRelativeRanks
findRelativeRanks:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    lea     r15, [buf506]
    xor     ebx, ebx
.out:
    cmp     ebx, r13d
    jge     .done
    mov     eax, [r12 + rbx*4]
    xor     ecx, ecx
    mov     edx, 1
.cnt:
    cmp     ecx, r13d
    jge     .cntd
    mov     edi, [r12 + rcx*4]
    cmp     edi, eax
    jle     .cn
    inc     edx
.cn:
    inc     ecx
    jmp     .cnt
.cntd:
    cmp     edx, 1
    jne     .r2
    lea     rdi, [g506]
    jmp     .store
.r2:
    cmp     edx, 2
    jne     .r3
    lea     rdi, [s506]
    jmp     .store
.r3:
    cmp     edx, 3
    jne     .rn
    lea     rdi, [b506]
    jmp     .store
.rn:
    lea     rdi, [out506]
    mov     [rdi + rbx*8], r15
    mov     eax, edx
    call    .wnum
    mov     byte [r15], 0
    inc     r15
    jmp     .next
.store:
    lea     rcx, [out506]
    mov     [rcx + rbx*8], rdi
.next:
    inc     ebx
    jmp     .out
.done:
    mov     [r14], r13d
    lea     rax, [out506]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.wnum:
    mov     r9d, 10
    xor     r8d, r8d
.d1:
    xor     edx, edx
    div     r9d
    add     dl, 48
    push    rdx
    inc     r8d
    test    eax, eax
    jnz     .d1
.d2:
    pop     rdx
    mov     [r15], dl
    inc     r15
    dec     r8d
    jnz     .d2
    ret
