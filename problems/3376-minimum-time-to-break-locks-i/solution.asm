; LeetCode 3376. Minimum Time to Break Locks I
; int findMinimumTime(int *strength, int strengthSize, int k)
; 位掩码 DP：dp[mask] 表示已打碎 mask 中锁的最小总时间。
; 当前倍率 X = 1 + k * popcount(mask)，打破锁 i 需要 ceil(strength[i] / X) 秒。
;
; System V AMD64 ABI: rdi = strength, esi = strengthSize, edx = k, 返回值 eax

default rel

section .text
global findMinimumTime
findMinimumTime:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r13, rdi                ; strength
    mov     r12d, esi               ; n
    mov     r14d, edx               ; k

    mov     ebx, 1
    mov     ecx, r12d
    shl     ebx, cl                 ; full = 1 << n
    mov     eax, ebx
    shl     rax, 3                  ; 字节数
    mov     r15, rax
    sub     rsp, rax

    mov     rax, 0x4000000000000000
    mov     rdi, rsp
    mov     ecx, ebx
    rep stosq
    mov     qword [rsp], 0

    xor     r10d, r10d
.mask:
    cmp     r10d, ebx
    jge     .done
    mov     r9, qword [rsp + r10*8]
    mov     rax, 0x4000000000000000
    cmp     r9, rax
    je      .next_mask

    ; X = 1 + k * popcount(mask)
    mov     eax, r10d
    xor     ecx, ecx
.pop:
    test    eax, eax
    jz      .pop_done
    mov     edx, eax
    and     edx, 1
    add     ecx, edx
    shr     eax, 1
    jmp     .pop
.pop_done:
    imul    ecx, r14d
    inc     ecx
    mov     r11d, ecx               ; X

    xor     r8d, r8d
.p_loop:
    cmp     r8d, r12d
    jge     .next_mask
    bt      r10d, r8d
    jc      .p_next
    movsxd  rax, dword [r13 + r8*4]
    movsxd  rcx, r11d
    add     rax, rcx
    dec     rax
    xor     edx, edx
    div     rcx                     ; ceil(strength / X)
    add     rax, r9
    mov     ecx, r8d
    mov     edx, 1
    shl     edx, cl
    or      edx, r10d
    movsxd  rdx, edx
    cmp     rax, qword [rsp + rdx*8]
    jge     .p_next
    mov     qword [rsp + rdx*8], rax
.p_next:
    inc     r8d
    jmp     .p_loop
.next_mask:
    inc     r10d
    jmp     .mask

.done:
    lea     eax, [rbx - 1]
    movsxd  rax, eax
    mov     rax, qword [rsp + rax*8]
    add     rsp, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
