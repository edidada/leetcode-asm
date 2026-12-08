; LeetCode 3551. Minimum Swaps to Sort by Digit Sum
; int minSwaps(int *nums, int numsSize)
; 目标是按 (数位和, 数值) 升序排列。先预计算数位和，再用归并排序得到排序后
; 每个位置应放的原下标，最后把该排列分解为循环，答案 = sum(循环长度 - 1)。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 4
ms_dsarr:
    resd 100005
ms_idx:
    resd 100005
ms_tmp:
    resd 100005
align 1
ms_vis:
    resb 100005

section .text
global minSwaps
minSwaps:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 48

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    lea     r14, [rel ms_dsarr]
    lea     rbx, [rel ms_idx]
    lea     rbp, [rel ms_tmp]

    ; 预计算每个数的数位和
    xor     ecx, ecx
.ds_loop:
    cmp     ecx, r13d
    jge     .ds_done
    movsxd  rax, ecx
    mov     eax, [r12 + rax*4]
    xor     r11d, r11d
.ds_inner:
    test    eax, eax
    jz      .ds_store
    xor     edx, edx
    mov     r10d, 10
    div     r10d
    add     r11d, edx
    jmp     .ds_inner
.ds_store:
    mov     [r14 + rcx*4], r11d
    inc     ecx
    jmp     .ds_loop
.ds_done:

    ; idx[i] = i
    xor     ecx, ecx
.idx_init:
    cmp     ecx, r13d
    jge     .sort
    mov     [rbx + rcx*4], ecx
    inc     ecx
    jmp     .idx_init

    ; 自底向上归并排序，比较 (数位和, 数值)
.sort:
    mov     dword [rsp], 1          ; width
.sg_outer:
    mov     r8d, [rsp]
    cmp     r8d, r13d
    jge     .sorted
    xor     r9d, r9d                ; left
.sg_seg:
    mov     r8d, [rsp]
    cmp     r9d, r13d
    jge     .sg_pass
    lea     r10d, [r9d + r8d]       ; mid
    cmp     r10d, r13d
    jle     .sg_mid
    mov     r10d, r13d
.sg_mid:
    mov     [rsp + 8], r10d
    lea     r11d, [r10d + r8d]      ; right
    cmp     r11d, r13d
    jle     .sg_right
    mov     r11d, r13d
.sg_right:
    mov     [rsp + 16], r11d
    mov     esi, r9d                ; i
    mov     edi, [rsp + 8]          ; j
    mov     r15d, r9d               ; k

.sg_merge:
    cmp     esi, [rsp + 8]
    jge     .sg_copy_j
    cmp     edi, [rsp + 16]
    jge     .sg_copy_i
    mov     eax, [rbx + rsi*4]
    mov     ecx, [rbx + rdi*4]
    mov     r8d, [r14 + rax*4]
    mov     r9d, [r14 + rcx*4]
    cmp     r8d, r9d
    jl      .sg_take_i
    jg      .sg_take_j
    mov     r10d, [r12 + rax*4]
    mov     r11d, [r12 + rcx*4]
    cmp     r10d, r11d
    jl      .sg_take_i
    jg      .sg_take_j
    cmp     eax, ecx
    jl      .sg_take_i
.sg_take_j:
    mov     [rbp + r15*4], ecx
    inc     edi
    jmp     .sg_next
.sg_take_i:
    mov     [rbp + r15*4], eax
    inc     esi
.sg_next:
    inc     r15d
    jmp     .sg_merge

.sg_copy_i:
    cmp     esi, [rsp + 8]
    jge     .sg_done
    mov     eax, [rbx + rsi*4]
    mov     [rbp + r15*4], eax
    inc     esi
    inc     r15d
    jmp     .sg_copy_i
.sg_copy_j:
    cmp     edi, [rsp + 16]
    jge     .sg_done
    mov     eax, [rbx + rdi*4]
    mov     [rbp + r15*4], eax
    inc     edi
    inc     r15d
    jmp     .sg_copy_j
.sg_done:
    mov     r9d, [rsp + 16]
    jmp     .sg_seg

.sg_pass:
    xor     ecx, ecx
.sg_cp:
    cmp     ecx, r13d
    jge     .sg_cpd
    mov     eax, [rbp + rcx*4]
    mov     [rbx + rcx*4], eax
    inc     ecx
    jmp     .sg_cp
.sg_cpd:
    mov     eax, [rsp]
    shl     eax, 1
    mov     [rsp], eax
    jmp     .sg_outer
.sorted:

    ; 统计排列的循环数
    lea     r8, [rel ms_vis]
    xor     ecx, ecx
.vis_clr:
    cmp     ecx, r13d
    jge     .cyc_init
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .vis_clr
.cyc_init:
    xor     edi, edi                ; 答案
    xor     ecx, ecx
.cyc_outer:
    cmp     ecx, r13d
    jge     .done
    cmp     byte [r8 + rcx], 0
    jne     .cyc_next
    mov     esi, ecx
    xor     edx, edx                ; 循环长度
.cyc_walk:
    cmp     byte [r8 + rsi], 0
    jne     .cyc_end
    mov     byte [r8 + rsi], 1
    movsxd  rax, esi
    mov     esi, [rbx + rax*4]
    inc     edx
    jmp     .cyc_walk
.cyc_end:
    dec     edx
    add     edi, edx
.cyc_next:
    inc     ecx
    jmp     .cyc_outer
.done:
    mov     eax, edi
    add     rsp, 48
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
