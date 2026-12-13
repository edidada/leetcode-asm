; LeetCode 453. Minimum Moves to Equal Array Elements
; int minMoves(int *nums, int numsSize)
;
; 每次把 n-1 个元素加一，等价于把一个元素减一；最终都等于最小值，答案为 sum - n*min。

default rel

section .text

global minMoves
minMoves:
    push    rbx
    push    r12
    push    r13

    mov     r12, rdi
    mov     r13d, esi
    movsxd  rbx, dword [r12]
    xor     rcx, rcx
    xor     r8, r8
.loop:
    cmp     ecx, r13d
    jge     .loop_done
    movsxd  rax, ecx
    movsxd  rdx, dword [r12 + rax*4]
    add     r8, rdx
    cmp     rdx, rbx
    jge     .next
    mov     rbx, rdx
.next:
    inc     ecx
    jmp     .loop
.loop_done:
    movsxd  rax, r13d
    imul    rax, rbx
    sub     r8, rax
    mov     rax, r8
    pop     r13
    pop     r12
    pop     rbx
    ret