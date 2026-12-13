; LeetCode 477. Total Hamming Distance
; int totalHammingDistance(int *nums, int numsSize)
;
; 逐位统计 1 的个数 c，该位贡献 c * (n - c)。

default rel

section .text

global totalHammingDistance
totalHammingDistance:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    xor     r14d, r14d           ; answer
    xor     r15d, r15d           ; bit
.bit:
    cmp     r15d, 31
    jge     .done
    xor     ebx, ebx             ; ones
    xor     ebp, ebp             ; index
.cnt:
    cmp     ebp, r13d
    jge     .cntd
    movsxd  rax, ebp
    mov     edx, [r12 + rax*4]
    mov     ecx, r15d
    shr     edx, cl
    and     edx, 1
    add     ebx, edx
    inc     ebp
    jmp     .cnt
.cntd:
    mov     eax, r13d
    sub     eax, ebx
    imul    eax, ebx
    add     r14d, eax
    inc     r15d
    jmp     .bit
.done:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret