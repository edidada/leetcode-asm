; LeetCode 1648. Sell Diminishing-Valued Colored Balls
; int maxProfit(int* inventory, int inventorySize, int orders)
;
; 二分出阈值 k：把每个颜色卖到只剩 k 个（或更少）时，卖出的球数不超过 orders；
; 先把高于 k 的部分用等差数列一次算完，剩下的球都按 k 计价。

section .text
global maxProfit
maxProfit:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp

    mov     rbx, rdi                 ; inventory
    mov     r12d, esi                ; n
    mov     r13d, edx                ; orders
    ; 最大值
    xor     r14d, r14d
    xor     ecx, ecx
.mx:
    cmp     ecx, r12d
    jge     .mxd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    cmp     eax, r14d
    jle     .mxn
    mov     r14d, eax
.mxn:
    inc     ecx
    jmp     .mx
.mxd:
    ; 二分最小的 L 使 f(L) = sum(max(0, h-L)) <= orders
    xor     r8d, r8d                 ; lo
    mov     r9d, r14d                ; hi
.bin:
    cmp     r8d, r9d
    jge     .bind
    mov     ebp, r8d
    add     ebp, r9d
    shr     ebp, 1                   ; mid = L
    xor     r10, r10                 ; f(L)
    xor     ecx, ecx
.f:
    cmp     ecx, r12d
    jge     .fd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    sub     eax, ebp
    jle     .fn
    cdqe
    add     r10, rax
.fn:
    inc     ecx
    jmp     .f
.fd:
    movsxd  rax, r13d
    cmp     r10, rax
    jle     .set_hi
    lea     r8d, [rbp + 1]
    jmp     .bin
.set_hi:
    mov     r9d, ebp
    jmp     .bin
.bind:
    ; k = r8d；累加高于 k 的部分
    xor     r15, r15                 ; 答案
    xor     r10, r10                 ; 已卖出球数
    xor     ecx, ecx
.acc:
    cmp     ecx, r12d
    jge     .accd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    sub     eax, r8d
    jle     .an
    cdqe
    add     r10, rax                 ; sold += h-k
    ; term = (h + k + 1) * (h - k) / 2
    movsxd  rdx, ecx
    mov     edx, [rbx + rdx*4]       ; h
    mov     esi, edx
    sub     esi, r8d                 ; d = h-k
    lea     edi, [rdx + r8]
    inc     edi                      ; h+k+1
    ; 先把偶数因子除以 2
    test    esi, 1
    jnz     .odd2
    shr     esi, 1
    jmp     .mul
.odd2:
    shr     edi, 1
.mul:
    movsxd  rax, esi
    movsxd  rdx, edi
    imul    rax, rdx                 ; term
    add     r15, rax
    mov     rax, r15
    xor     edx, edx
    mov     r11, 1000000007
    div     r11
    mov     r15, rdx
.an:
    inc     ecx
    jmp     .acc
.accd:
    ; 剩余球数按 k 计价
    movsxd  rax, r13d
    sub     rax, r10                 ; rem
    jle     .done
    movsxd  rdx, r8d
    imul    rax, rdx
    add     r15, rax
    mov     rax, r15
    xor     edx, edx
    mov     r11, 1000000007
    div     r11
    mov     r15, rdx
.done:
    mov     eax, r15d
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
