; LeetCode 2513. Minimize the Maximum of Two Arrays
; int minimizeSet(int divisor1, int divisor2, int uniqueCnt1, int uniqueCnt2)
;
; 二分最大值 x：arr1 可用 x - x/d1 个，arr2 可用 x - x/d2 个，
; 两个数组互斥还要求前 x 个数中至少 c1+c2 个不属于「d1 或 d2 的倍数」。

section .text
global minimizeSet
minimizeSet:
    push    rbx
    push    r12
    push    r13
    push    r14
    mov     r12d, edi               ; d1
    mov     r13d, esi               ; d2
    mov     r14d, edx               ; c1
    mov     ebx, ecx                ; c2
    ; lcm = d1/g*d2
    mov     eax, r12d
    mov     ecx, r13d
.g:
    test    ecx, ecx
    jz      .gd
    xor     edx, edx
    div     ecx
    mov     eax, ecx
    mov     ecx, edx
    jmp     .g
.gd:
    ; eax = gcd
    mov     ecx, r12d
    xor     edx, edx
    mov     esi, eax
    mov     eax, ecx
    div     esi                     ; eax = d1/g
    mov     ecx, r13d
    imul    rcx, rax                ; lcm（64 位）
    ; 二分 [1, 2e9]
    mov     r8, 1                   ; lo
    mov     r9, 2000000000          ; hi
.bs:
    cmp     r8, r9
    jge     .bsd
    mov     r10, r8
    add     r10, r9
    shr     r10, 1                  ; mid
    ; a = mid - mid/d1
    mov     rax, r10
    xor     edx, edx
    div     r12
    mov     r11, r10
    sub     r11, rax                ; a
    cmp     r11, r14
    jl      .low
    ; b = mid - mid/d2
    mov     rax, r10
    xor     edx, edx
    div     r13
    mov     r11, r10
    sub     r11, rax
    cmp     r11, rbx
    jl      .low
    ; c = mid - mid/lcm >= c1+c2
    mov     rax, r10
    xor     edx, edx
    test    rcx, rcx
    jz      .nolcm
    div     rcx
    mov     r11, r10
    sub     r11, rax
    jmp     .cmpc
.nolcm:
    mov     r11, r10
.cmpc:
    mov     eax, r14d
    add     eax, ebx
    movsxd  rax, eax
    cmp     r11, rax
    jge     .high
.low:
    lea     r8, [r10 + 1]
    jmp     .bs
.high:
    mov     r9, r10
    jmp     .bs
.bsd:
    mov     rax, r8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
