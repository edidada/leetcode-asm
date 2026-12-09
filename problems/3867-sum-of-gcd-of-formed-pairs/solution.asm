; LeetCode 3867. Sum of GCD of Formed Pairs
; long long gcdSum(int *nums, int numsSize)
; 先算 prefixGcd[i] = gcd(nums[i], maxPrefix)，再升序排序，
; 之后每次取最小的与最大的配对求 gcd 并累加。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 8
gs_buf:     resd 100005

section .text
sift_int:
    lea     eax, [r9 + r9 + 1]
    cmp     eax, r10d
    jge     .done
    lea     edx, [rax + 1]
    cmp     edx, r10d
    jge     .cmp
    mov     ecx, [rdi + rax*4]
    mov     r11d, [rdi + rdx*4]
    cmp     ecx, r11d
    jge     .cmp
    mov     eax, edx
.cmp:
    mov     ecx, [rdi + rax*4]
    mov     edx, [rdi + r9*4]
    cmp     edx, ecx
    jge     .done
    mov     [rdi + r9*4], ecx
    mov     [rdi + rax*4], edx
    mov     r9d, eax
    jmp     sift_int
.done:
    ret

sort_ints:
    push    rbx
    mov     r8d, esi
    shr     r8d, 1
    dec     r8d
.build:
    test    r8d, r8d
    js      .prep
    mov     r9d, r8d
    mov     r10d, esi
    call    sift_int
    dec     r8d
    jmp     .build
.prep:
    mov     r8d, esi
    dec     r8d
.extract:
    test    r8d, r8d
    jle     .fin
    mov     eax, [rdi]
    mov     ecx, [rdi + r8*4]
    mov     [rdi], ecx
    mov     [rdi + r8*4], eax
    xor     r9d, r9d
    mov     r10d, r8d
    call    sift_int
    dec     r8d
    jmp     .extract
.fin:
    pop     rbx
    ret

; gcd(edi, esi) -> eax
gcd32:
    push    rbx
    mov     eax, edi
    mov     ebx, esi
.gl:
    test    ebx, ebx
    jz      .gd
    xor     edx, edx
    div     ebx
    mov     eax, ebx
    mov     ebx, edx
    jmp     .gl
.gd:
    pop     rbx
    ret

global gcdSum
gcdSum:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    lea     r14, [rel gs_buf]
    mov     r8d, 0x80000000         ; 前缀最大值
    xor     ecx, ecx
.build:
    cmp     ecx, r13d
    jge     .sort
    mov     eax, [r12 + rcx*4]
    cmp     eax, r8d
    jle     .keep
    mov     r8d, eax
.keep:
    mov     edi, eax
    mov     esi, r8d
    push    rcx
    push    r8
    call    gcd32
    pop     r8
    pop     rcx
    movsxd  rdx, ecx
    mov     [r14 + rdx*4], eax
    inc     ecx
    jmp     .build
.sort:
    mov     rdi, r14
    mov     esi, r13d
    call    sort_ints

    xor     r15, r15                ; 答案
    xor     ecx, ecx                ; 左
    mov     edx, r13d
    dec     edx                     ; 右
.pair:
    cmp     ecx, edx
    jge     .done
    movsxd  rax, ecx
    mov     edi, [r14 + rax*4]
    movsxd  rax, edx
    mov     esi, [r14 + rax*4]
    push    rcx
    push    rdx
    call    gcd32
    pop     rdx
    pop     rcx
    movsxd  rax, eax
    add     r15, rax
    inc     ecx
    dec     edx
    jmp     .pair
.done:
    mov     rax, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits