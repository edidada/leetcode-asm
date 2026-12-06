; LeetCode 2197. Replace Non-Coprime Numbers in Array
; int *replaceNonCoprimes(int *nums, int numsSize, int *returnSize)
; 用栈模拟：新元素与栈顶的最大公约数大于 1 时，两者替换为它们的
; 最小公倍数（lcm），并继续与新的栈顶比较；否则压栈。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 4
rnc_stack: resd 100000

section .text
global replaceNonCoprimes
replaceNonCoprimes:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14

    mov     rbp, rdx                ; returnSize
    lea     rbx, [rel rnc_stack]
    mov     r12d, esi               ; n
    xor     r13d, r13d              ; 栈顶
    xor     r14d, r14d              ; i

.loop:
    cmp     r14d, r12d
    jge     .done

    movsxd  r10, dword [rdi + r14*4]    ; x

.merge:
    test    r13d, r13d
    jz      .push
    movsxd  r11, dword [rbx + r13*4 - 4]    ; t = 栈顶

    ; gcd(t, x)，结果放在 r8
    mov     r8, r11
    mov     r9, r10
.gcd:
    test    r9, r9
    jz      .gcd_done
    mov     rax, r8
    xor     edx, edx
    div     r9
    mov     r8, r9
    mov     r9, rdx
    jmp     .gcd
.gcd_done:
    cmp     r8, 1
    jle     .push                   ; 互质，保留栈顶

    ; x = (t / gcd) * x
    mov     rax, r11
    xor     edx, edx
    div     r8
    imul    rax, r10
    mov     r10, rax
    dec     r13d
    jmp     .merge

.push:
    mov     dword [rbx + r13*4], r10d
    inc     r13d
    inc     r14d
    jmp     .loop

.done:
    mov     dword [rbp], r13d
    mov     rax, rbx
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
