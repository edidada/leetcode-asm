; LeetCode 410. Split Array Largest Sum
; int splitArray(int *nums, int numsSize, int k)
;
; 二分答案：下界为最大元素，上界为总和；用贪心判断「每段和不超过 mid 时最少需要几段」。

default rel

section .text

global splitArray
splitArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    movsxd  r14, edx

    xor     ebx, ebx
    xor     ebp, ebp
    xor     ecx, ecx
.loop:
    cmp     ecx, r13d
    jge     .loop_done
    movsxd  rax, ecx
    movsxd  rdx, dword [r12 + rax*4]
    add     rbp, rdx
    cmp     rdx, rbx
    jle     .l_next
    mov     rbx, rdx
.l_next:
    inc     ecx
    jmp     .loop
.loop_done:
    mov     r15, rbp
    inc     r15
.bsearch:
    cmp     rbx, r15
    jge     .done
    mov     rax, rbx
    add     rax, r15
    shr     rax, 1
    mov     r8, rax
    xor     ecx, ecx
    xor     r9d, r9d
    mov     r10, 1
.feasible:
    cmp     ecx, r13d
    jge     .feasible_done
    movsxd  rax, ecx
    movsxd  rdx, dword [r12 + rax*4]
    add     r9, rdx
    cmp     r9, r8
    jle     .f_next
    inc     r10
    mov     r9, rdx
.f_next:
    inc     ecx
    jmp     .feasible
.feasible_done:
    cmp     r10, r14
    jg      .too_small
    mov     r15, r8
    jmp     .bsearch
.too_small:
    lea     rbx, [r8 + 1]
    jmp     .bsearch
.done:
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret