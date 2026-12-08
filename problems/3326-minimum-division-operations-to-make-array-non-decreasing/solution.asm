; LeetCode 3326. Minimum Division Operations to Make Array Non Decreasing
; int minOperations(int *nums, int numsSize)
; 从右往左处理：除以最大真因数等价于把 x 变成它的最小质因数（一次操作）。
; 若变换后仍大于右侧数则无解。质数的最小质因数是自身，因此无法变小。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
align 4
t3326_spf:
    resd 1000005
t3326_arr:
    resd 100005

section .text
global minOperations
minOperations:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n

    ; 最大值
    xor     ebx, ebx
    xor     ecx, ecx
.findmax:
    cmp     ecx, r13d
    jge     .sieve_prep
    mov     eax, dword [r12 + rcx*4]
    cmp     eax, ebx
    jle     .fm_next
    mov     ebx, eax
.fm_next:
    inc     ecx
    jmp     .findmax

.sieve_prep:
    lea     r8, [rel t3326_spf]
    mov     rdi, r8
    xor     eax, eax
    lea     ecx, [rbx + 1]
    rep stosd
    mov     ecx, 2
.sieve:
    cmp     ecx, ebx
    jg      .prepare
    cmp     dword [r8 + rcx*4], 0
    jne     .snext
    mov     dword [r8 + rcx*4], ecx     ; 质数的 SPF 是自己
    mov     rax, rcx
    imul    rax, rcx
    cmp     rax, rbx
    jg      .snext
    mov     edx, eax
.multiples:
    cmp     edx, ebx
    jg      .snext
    cmp     dword [r8 + rdx*4], 0
    jne     .mnext
    mov     dword [r8 + rdx*4], ecx
.mnext:
    add     edx, ecx
    jmp     .multiples
.snext:
    inc     ecx
    jmp     .sieve

.prepare:
    lea     rdi, [rel t3326_arr]
    mov     rsi, r12
    mov     ecx, r13d
    rep movsd
    lea     r9, [rel t3326_arr]
    mov     ecx, r13d
    sub     ecx, 2
    xor     r10d, r10d              ; 操作次数
.back:
    test    ecx, ecx
    js      .done
    mov     eax, dword [r9 + rcx*4]
    mov     r11d, dword [r9 + rcx*4 + 4]
    cmp     eax, r11d
    jle     .set
    ; 除以最大真因数等价于把 x 变成它的最小质因数
    mov     esi, dword [r8 + rax*4]
    cmp     esi, r11d
    jg      .fail
    mov     eax, esi
    inc     r10d
.set:
    mov     dword [r9 + rcx*4], eax
    dec     ecx
    jmp     .back
.done:
    mov     eax, r10d
    jmp     .ret
.fail:
    mov     eax, -1
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
