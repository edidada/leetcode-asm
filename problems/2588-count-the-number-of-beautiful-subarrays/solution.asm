; LeetCode 2588. Count the Number of Beautiful Subarrays
; long long beautifulSubarrays(int* nums, int numsSize)
;
; 子数组异或为 0 即「美丽」。统计前缀异或中相等元素对的个数，
; 用开放寻址哈希表按值计数。

section .bss
hk: resd 1048576
hc: resd 1048576

section .text
global beautifulSubarrays
beautifulSubarrays:
    push    rbx
    push    r12
    push    r13
    push    r14
    mov     rbx, rdi
    mov     r12d, esi
    lea     rdi, [rel hk]
    lea     rsi, [rel hc]
    xor     ecx, ecx
.z:
    cmp     ecx, 1048576
    jge     .zd
    mov     dword [rdi + rcx*4], -1
    mov     dword [rsi + rcx*4], 0
    inc     ecx
    jmp     .z
.zd:
    xor     r13d, r13d              ; 前缀异或
    xor     r14, r14                ; ans
    ; 先插入 0
    call    ins0
    xor     ecx, ecx
.l:
    cmp     ecx, r12d
    jge     .ld
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    xor     r13d, edx
    ; 查找/插入 r13d
    mov     eax, r13d
    imul    eax, eax, 0x9E3779B1
    shr     eax, 12
    and     eax, 0FFFFFh
    lea     rdi, [rel hk]
    lea     rsi, [rel hc]
.probe:
    movsxd  rdx, eax
    mov     r8d, [rdi + rdx*4]
    cmp     r8d, -1
    je      .empty
    cmp     r8d, r13d
    je      .hit
    inc     eax
    and     eax, 0FFFFFh
    jmp     .probe
.empty:
    mov     [rdi + rdx*4], r13d
    mov     dword [rsi + rdx*4], 1
    jmp     .nx
.hit:
    movsxd  r8, r8d
    mov     r9d, [rsi + rdx*4]
    movsxd  r9, r9d
    add     r14, r9
    inc     dword [rsi + rdx*4]
.nx:
    inc     ecx
    jmp     .l
.ld:
    mov     rax, r14
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
ins0:
    mov     eax, 0
    lea     rdi, [rel hk]
    lea     rsi, [rel hc]
    mov     dword [rdi], 0
    mov     dword [rsi], 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
