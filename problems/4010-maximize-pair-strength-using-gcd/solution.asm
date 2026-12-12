; LeetCode 4010. Maximize Pair Strength Using GCD
; long long maxPairStrength(int *nums, int numsSize)
; 强度 = (a*b) / gcd(a,b)^2 = (a/g) * (b/g)，枚举所有点对取最大。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global maxPairStrength
maxPairStrength:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    xor     r14, r14                ; 当前最大
    xor     ecx, ecx                ; i
.outer:
    cmp     ecx, r13d
    jge     .done
    lea     r15d, [rcx + 1]         ; j
.inner:
    cmp     r15d, r13d
    jge     .outernext
    movsxd  rax, ecx
    mov     r8d, [r12 + rax*4]      ; a
    movsxd  rax, r15d
    mov     r9d, [r12 + rax*4]      ; b

    mov     ebx, r8d                ; gcd 工作寄存器
    mov     r11d, r9d
.gcd:
    test    r11d, r11d
    jz      .fin
    mov     eax, ebx
    xor     edx, edx
    div     r11d
    mov     ebx, r11d
    mov     r11d, edx
    jmp     .gcd
.fin:
    mov     eax, r8d
    xor     edx, edx
    div     ebx
    mov     r8d, eax                ; a / g
    mov     eax, r9d
    xor     edx, edx
    div     ebx
    mov     r9d, eax                ; b / g

    mov     eax, r8d
    imul    rax, r9
    cmp     rax, r14
    jle     .next
    mov     r14, rax
.next:
    inc     r15d
    jmp     .inner
.outernext:
    inc     ecx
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