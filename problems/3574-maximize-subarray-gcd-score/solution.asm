; LeetCode 3574. Maximize Subarray GCD Score
; long long maxGCDScore(int *nums, int numsSize, int k)
; 枚举所有子数组。设子数组 GCD 为 g，每个数含因子 2 的个数为 c[i]，
; 其中最小值为 m、出现次数为 t。只有把 t 个“2 因子最少”的数全部翻倍，
; GCD 才能从 g 变成 2g；因此 t <= k 时得分为 len*2g，否则为 len*g。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .bss
align 4
gcd_twos:
    resd 1600

section .text
global maxGCDScore
maxGCDScore:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                 ; nums
    mov     r13d, esi                ; n
    mov     r14d, edx                ; k
    lea     r15, [rel gcd_twos]

    xor     ecx, ecx
.pre:
    cmp     ecx, r13d
    jge     .pre_done
    mov     eax, dword [r12 + rcx*4]
    xor     edx, edx
.cnt2:
    test    al, 1
    jnz     .store2
    shr     eax, 1
    inc     edx
    jmp     .cnt2
.store2:
    mov     dword [r15 + rcx*4], edx
    inc     ecx
    jmp     .pre
.pre_done:

    xor     ebp, ebp                 ; 最优得分
    xor     ebx, ebx                 ; 左端点
.outer:
    cmp     ebx, r13d
    jge     .done
    xor     r8d, r8d                 ; 当前 GCD
    mov     r9d, 0x7fffffff          ; 最小 2 因子个数
    xor     r10d, r10d               ; 最小值出现次数
    mov     ecx, ebx                 ; 右端点
.inner:
    cmp     ecx, r13d
    jge     .next_outer

    ; g = gcd(g, nums[r])
    mov     eax, r8d
    mov     esi, dword [r12 + rcx*4]
.gcd:
    test    esi, esi
    jz      .gcd_done
    xor     edx, edx
    div     esi
    mov     eax, esi
    mov     esi, edx
    jmp     .gcd
.gcd_done:
    mov     r8d, eax

    mov     edi, dword [r15 + rcx*4]
    cmp     edi, r9d
    jge     .cmp_min
    mov     r9d, edi
    mov     r10d, 1
    jmp     .score
.cmp_min:
    jne     .score
    inc     r10d

.score:
    mov     eax, r8d
    cmp     r10d, r14d
    jg      .val_ready
    add     eax, eax                ; t <= k，可以翻倍 GCD
.val_ready:
    mov     esi, ecx
    sub     esi, ebx
    inc     esi                     ; 子数组长度
    movsxd  rsi, esi
    imul    rax, rsi
    cmp     rax, rbp
    jle     .no_best
    mov     rbp, rax
.no_best:
    inc     ecx
    jmp     .inner

.next_outer:
    inc     ebx
    jmp     .outer

.done:
    mov     rax, rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
