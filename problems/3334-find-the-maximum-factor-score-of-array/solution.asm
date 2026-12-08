; LeetCode 3334. Find the Maximum Factor Score of Array
; long long maxScore(int *nums, int numsSize)
; 枚举删除哪一个元素（以及不删除），对剩余元素求 gcd 与 lcm 的乘积取最大。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

default rel

section .text
global maxScore
maxScore:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    xor     r14d, r14d              ; best = 0
    xor     r15d, r15d              ; remove = 0 .. n（n 表示不删除）

.outer:
    cmp     r15d, r13d
    jg      .done

    xor     r8d, r8d                ; g = 0
    mov     r9d, 1                  ; l = 1
    xor     ecx, ecx                ; j = 0

.inner:
    cmp     ecx, r13d
    jge     .inner_done
    cmp     ecx, r15d
    je      .skip
    movsxd  r10, dword [r12 + rcx*4] ; a = nums[j]

    ; g = gcd(g, a)
    mov     rax, r8
    mov     rdx, r10
.gcd_g:
    test    rdx, rdx
    jz      .gcd_g_done
    mov     r11, rdx
    xor     edx, edx
    div     r11
    mov     rax, r11
    jmp     .gcd_g
.gcd_g_done:
    mov     r8, rax

    ; l = l / gcd(l, a) * a
    mov     rax, r9
    mov     rdx, r10
.gcd_l:
    test    rdx, rdx
    jz      .gcd_l_done
    mov     r11, rdx
    xor     edx, edx
    div     r11
    mov     rax, r11
    jmp     .gcd_l
.gcd_l_done:
    mov     r11, rax
    mov     rax, r9
    xor     edx, edx
    div     r11
    imul    rax, r10
    mov     r9, rax

.skip:
    inc     ecx
    jmp     .inner

.inner_done:
    mov     rax, r8
    imul    rax, r9
    cmp     rax, r14
    cmovg   r14, rax
    inc     r15d
    jmp     .outer

.done:
    mov     rax, r14
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
