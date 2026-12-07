; LeetCode 2597. The Number of Beautiful Subsets
; int beautifulSubsets(int *nums, int numsSize, int k)
; 回溯枚举子集。用计数数组记录当前已选数字，加入 x 前检查 x-k 与 x+k 是否已出现。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .bss
align 4
bs_cnt: resd 2001

section .text
; 参数：rdi = nums, esi = n, edx = k, ecx = index
; 返回：eax = 合法子集数量（包含空集）
bs_dfs:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    mov     r15d, ecx
    lea     rbp, [rel bs_cnt]

    cmp     r15d, r13d
    jge     .leaf

    ; 不选当前元素
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, r14d
    lea     ecx, [r15 + 1]
    call    bs_dfs
    mov     ebx, eax

    ; 检查能否选择当前元素
    mov     eax, dword [r12 + r15*4]
    mov     ecx, eax
    sub     ecx, r14d
    cmp     ecx, 0
    jl      .no_low
    cmp     dword [rbp + rcx*4], 0
    jne     .skip_include
.no_low:
    mov     ecx, eax
    add     ecx, r14d
    cmp     ecx, 2000
    jg      .no_high
    cmp     dword [rbp + rcx*4], 0
    jne     .skip_include
.no_high:
    inc     dword [rbp + rax*4]
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, r14d
    lea     ecx, [r15 + 1]
    call    bs_dfs
    add     ebx, eax
    mov     eax, dword [r12 + r15*4]
    dec     dword [rbp + rax*4]

.skip_include:
    mov     eax, ebx
    jmp     .done
.leaf:
    mov     eax, 1
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

global beautifulSubsets
beautifulSubsets:
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx

    lea     rdi, [rel bs_cnt]
    xor     eax, eax
    mov     ecx, 2001
    rep stosd

    mov     rdi, r12
    mov     esi, r13d
    mov     edx, r14d
    xor     ecx, ecx
    call    bs_dfs
    dec     eax                     ; 去掉空集

    pop     r14
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
