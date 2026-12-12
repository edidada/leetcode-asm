; LeetCode 4048. Count Values with Equally Spaced Occurrences I
; int countSpecialIntegers(int *nums, int numsSize)
; 统计"恰好出现 3 次且下标等差"的不同数值个数。
;
; System V AMD64 ABI: rdi = nums, esi = n

default rel

section .text
global countSpecialIntegers
countSpecialIntegers:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    xor     r14d, r14d              ; 答案
    xor     ebx, ebx                ; i
.outer:
    cmp     ebx, r13d
    jge     .done
    ; 只处理首次出现
    xor     ecx, ecx
.firstchk:
    cmp     ecx, ebx
    jge     .firstok
    movsxd  rax, ecx
    mov     edx, [r12 + rax*4]
    movsxd  rax, ebx
    cmp     edx, [r12 + rax*4]
    je      .inext
    inc     ecx
    jmp     .firstchk
.firstok:
    ; 收集出现位置
    movsxd  rax, ebx
    mov     r15d, [r12 + rax*4]     ; 目标值
    xor     r8d, r8d                ; 出现次数
    xor     r9d, r9d                ; p1
    xor     r10d, r10d              ; p2
    xor     r11d, r11d              ; p3
    mov     ecx, ebx
.collect:
    cmp     ecx, r13d
    jge     .collected
    movsxd  rax, ecx
    cmp     [r12 + rax*4], r15d
    jne     .cnext
    inc     r8d
    cmp     r8d, 1
    jne     .c2
    mov     r9d, ecx
    jmp     .cnext
.c2:
    cmp     r8d, 2
    jne     .c3
    mov     r10d, ecx
    jmp     .cnext
.c3:
    cmp     r8d, 3
    jne     .cnext
    mov     r11d, ecx
.cnext:
    inc     ecx
    jmp     .collect
.collected:
    cmp     r8d, 3
    jne     .inext
    mov     eax, r10d
    sub     eax, r9d
    mov     ecx, r11d
    sub     ecx, r10d
    cmp     eax, ecx
    jne     .inext
    inc     r14d
.inext:
    inc     ebx
    jmp     .outer
.done:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits