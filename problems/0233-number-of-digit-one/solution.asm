; LeetCode 233. Number of Digit One
; int countDigitOne(int n)
;
; 逐位统计：factor 从 1 开始，higher = n/(factor*10)、cur = (n/factor)%10、lower = n%factor，
; 贡献 = higher*factor + (cur==0 ? 0 : cur==1 ? lower+1 : factor)。全程 64 位。

default rel

section .text

global countDigitOne
countDigitOne:
    push    rbx
    push    r12
    push    r13
    push    r14

    movsxd  r12, edi
    xor     r13, r13
    mov     r14, 1
.loop:
    cmp     r14, r12
    jg      .done
    mov     rax, r12
    xor     edx, edx
    mov     rbx, r14
    imul    rbx, rbx, 10
    div     rbx
    mov     r8, rax
    mov     rax, r12
    xor     edx, edx
    div     r14
    xor     edx, edx
    mov     rcx, 10
    div     rcx
    mov     r9, rdx
    mov     rax, r12
    xor     edx, edx
    div     r14
    mov     r10, rdx
    mov     rax, r8
    imul    rax, r14
    add     r13, rax
    cmp     r9, 0
    je      .next
    cmp     r9, 1
    jne     .more
    lea     rax, [r10 + 1]
    add     r13, rax
    jmp     .next
.more:
    add     r13, r14
.next:
    imul    r14, r14, 10
    jmp     .loop
.done:
    mov     rax, r13
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret