; LeetCode 2681. Power of Heroes
; int sumOfPower(int* nums, int numsSize)
;
; 升序排序后逐个把元素当作子集最大值：res += x*x*(p+x)，p = 2p + x，全程取模 1e9+7。

section .bss
b2681: resd 100005

section .text
global sumOfPower
sumOfPower:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, esi
    lea     rbx, [rel b2681]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    mov     rdi, rbx
    mov     esi, r12d
    call    sort_i32
    mov     r13, 1000000007
    xor     r14, r14                ; res
    xor     r15, r15                ; p
    xor     ecx, ecx
.l:
    cmp     ecx, r12d
    jge     .ld
    movsxd  rax, ecx
    mov     r8d, [rbx + rax*4]
    mov     r8, r8
    ; x*x % MOD
    mov     rax, r8
    imul    rax, r8
    xor     edx, edx
    div     r13
    mov     r9, rdx
    ; (p + x) % MOD
    mov     rax, r15
    add     rax, r8
    xor     edx, edx
    div     r13
    mov     r10, rdx
    ; res = (res + x^2 * (p+x)) % MOD
    mov     rax, r9
    imul    rax, r10
    xor     edx, edx
    div     r13
    add     r14, rdx
    mov     rax, r14
    xor     edx, edx
    div     r13
    mov     r14, rdx
    ; p = (2p + x) % MOD
    mov     rax, r15
    add     rax, rax
    add     rax, r8
    xor     edx, edx
    div     r13
    mov     r15, rdx
    inc     ecx
    jmp     .l
.ld:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---- 内部排序：int32 升序（堆排序），rdi = 数组，esi = 长度 ----
sort_i32:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, r12d
    sar     r13d, 1
.build:
    dec     r13d
    js      .bd
    mov     r14d, r13d
    mov     r15d, r12d
    call    .sift
    jmp     .build
.bd:
    mov     r13d, r12d
    dec     r13d
.sort:
    cmp     r13d, 0
    jle     .done
    movsxd  rax, r13d
    mov     ecx, [rbx]
    mov     edx, [rbx + rax*4]
    mov     [rbx], edx
    mov     [rbx + rax*4], ecx
    mov     r14d, 0
    mov     r15d, r13d
    call    .sift
    dec     r13d
    jmp     .sort
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.sift:
    mov     eax, r14d
    add     eax, eax
    inc     eax
    cmp     eax, r15d
    jge     .sret
    mov     r8d, eax
    lea     ecx, [rax + 1]
    cmp     ecx, r15d
    jge     .noc
    movsxd  rdx, eax
    mov     r9d, [rbx + rdx*4]
    movsxd  rdx, ecx
    mov     r10d, [rbx + rdx*4]
    cmp     r10d, r9d
    jle     .noc
    mov     r8d, ecx
.noc:
    movsxd  rdx, r14d
    mov     r9d, [rbx + rdx*4]
    movsxd  rdx, r8d
    mov     r10d, [rbx + rdx*4]
    cmp     r10d, r9d
    jle     .sret
    movsxd  rdx, r14d
    mov     ecx, [rbx + rdx*4]
    mov     [rbx + rdx*4], r10d
    movsxd  rdx, r8d
    mov     [rbx + rdx*4], ecx
    mov     r14d, r8d
    jmp     .sift
.sret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
