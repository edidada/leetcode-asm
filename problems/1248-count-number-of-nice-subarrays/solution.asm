; LeetCode 1248. Count Number of Nice Subarrays
; int numberOfSubarrays(int* nums, int numsSize, int k)
;
; 把偶数看成 0、奇数看成 1，问题变成「和恰为 k 的子数组个数」。
; 前缀和 + 计数表即可。

section .bss
align 8
ns_cnt: resd 100005

section .text
global numberOfSubarrays
numberOfSubarrays:
    push    rbx
    push    r12

    mov     rbx, rdi
    mov     r12d, esi
    mov     r11d, edx                 ; k（NASM 中 k 是 SIMD 寄存器名，须换寄存器保存）
    lea     rdi, [rel ns_cnt]
    mov     ecx, r12d
    inc     ecx
    xor     eax, eax
    rep stosd

    mov     dword [rel ns_cnt], 1
    xor     r8d, r8d                  ; 前缀和
    xor     r9d, r9d                  ; 答案
    xor     ecx, ecx
.l:
    cmp     ecx, r12d
    jge     .d
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    and     eax, 1
    add     r8d, eax
    mov     edx, r8d
    sub     edx, r11d
    js      .skip
    lea     rdi, [rel ns_cnt]
    movsxd  rdx, edx
    add     r9d, [rdi + rdx*4]
.skip:
    lea     rdi, [rel ns_cnt]
    movsxd  rax, r8d
    inc     dword [rdi + rax*4]
    inc     ecx
    jmp     .l
.d:
    mov     eax, r9d
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits