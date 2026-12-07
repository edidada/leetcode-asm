; LeetCode 3137. Minimum Number of Operations to Make Word K-Periodic
; int minimumOperationsToMakeKPeriodic(char *word, int k)
; 把单词切成 n/k 个长度为 k 的块，找出出现次数最多的块，
; 最少操作数就是总块数减去该最大频率。
;
; System V AMD64 ABI: rdi = word, esi = k, 返回值 eax

default rel

section .text
global minimumOperationsToMakeKPeriodic
minimumOperationsToMakeKPeriodic:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; word
    mov     r13d, esi               ; k

    ; 计算字符串长度
    xor     eax, eax
.len:
    cmp     byte [r12 + rax], 0
    je      .len_done
    inc     eax
    jmp     .len
.len_done:
    xor     edx, edx
    div     r13d
    mov     r14d, eax               ; blocks = len / k

    xor     r15d, r15d              ; 最大频率
    xor     ebx, ebx                ; i = 0

.outer:
    cmp     ebx, r14d
    jge     .done
    xor     r8d, r8d                ; 与块 i 相同的数量
    xor     r9d, r9d                ; j = 0

.inner:
    cmp     r9d, r14d
    jge     .next_i

    mov     eax, ebx
    imul    eax, r13d
    mov     r10d, eax               ; 块 i 的偏移
    mov     eax, r9d
    imul    eax, r13d
    mov     r11d, eax               ; 块 j 的偏移

    xor     ecx, ecx                ; t = 0
.compare:
    cmp     ecx, r13d
    jge     .equal
    mov     al, byte [r12 + r10]
    cmp     al, byte [r12 + r11]
    jne     .not_equal
    inc     r10d
    inc     r11d
    inc     ecx
    jmp     .compare

.equal:
    inc     r8d
.not_equal:
    inc     r9d
    jmp     .inner

.next_i:
    cmp     r8d, r15d
    jle     .skip
    mov     r15d, r8d
.skip:
    inc     ebx
    jmp     .outer

.done:
    mov     eax, r14d
    sub     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
