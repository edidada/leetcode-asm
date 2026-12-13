; LeetCode 539. Minimum Time Difference
; int findMinDifference(char **timePoints, int timePointsSize)

default rel

extern qsort

section .bss
align 4
t539: resd 10001

section .text

cmp539:
    mov     eax, [rdi]
    sub     eax, [rsi]
    ret

global findMinDifference
findMinDifference:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel t539]
    xor     ebx, ebx
.parse:
    cmp     ebx, r13d
    jge     .parsed
    movsxd  rax, ebx
    mov     rdx, [r12 + rax*8]
    movsx   eax, byte [rdx]
    sub     eax, '0'
    imul    eax, eax, 10
    movsx   ecx, byte [rdx + 1]
    sub     ecx, '0'
    add     eax, ecx                 ; hour
    imul    eax, eax, 60
    movsx   ecx, byte [rdx + 3]
    sub     ecx, '0'
    imul    ecx, ecx, 10
    movsx   r8d, byte [rdx + 4]
    sub     r8d, '0'
    add     ecx, r8d
    add     eax, ecx
    movsxd  rdx, ebx
    mov     [r14 + rdx*4], eax
    inc     ebx
    jmp     .parse
.parsed:
    mov     rdi, r14
    movsxd  rsi, r13d
    mov     edx, 4
    lea     rcx, [rel cmp539]
    call    qsort wrt ..plt

    mov     eax, r13d
    dec     eax
    movsxd  rax, eax
    mov     ecx, [r14 + rax*4]
    sub     ecx, [r14]
    mov     r15d, 1440
    sub     r15d, ecx
    mov     ebp, 1
.loop:
    cmp     ebp, r13d
    jge     .done
    movsxd  rax, ebp
    mov     ecx, [r14 + rax*4]
    lea     eax, [rbp - 1]
    movsxd  rax, eax
    sub     ecx, [r14 + rax*4]
    cmp     ecx, r15d
    jge     .next
    mov     r15d, ecx
.next:
    inc     ebp
    jmp     .loop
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