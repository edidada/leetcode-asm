; LeetCode 2212. Maximum Points in an Archery Competition
; int *maximumBobPoints(int numArrows, int *aliceArrows, int aliceArrowsSize,
;                       int *returnSize)
; 一共 12 个计分区间，直接枚举 0..4095 的位掩码：想拿下第 i 区，Bob 至少
; 需要 aliceArrows[i] + 1 支箭。选出总箭数不超过 numArrows 且得分最高的
; 方案，剩下用不完的箭全部塞进已经拿下的区间（不影响胜负）。
;
; System V AMD64 ABI: edi = numArrows, rsi = aliceArrows,
;                     edx = aliceArrowsSize, rcx = returnSize

default rel

%define SECTIONS 12
%define MAXMASK  4096

section .bss
align 4
aa_out: resd SECTIONS

section .text
global maximumBobPoints
maximumBobPoints:
    push    rbx
    push    r12

    mov     r10, rcx                ; returnSize
    mov     r11d, edi               ; numArrows
    xor     r8d, r8d                ; 最佳得分
    xor     r9d, r9d                ; 最佳掩码
    xor     ecx, ecx                ; 掩码

.mask_loop:
    xor     eax, eax                ; 需要的箭数
    xor     edx, edx                ; 得分
    xor     ebx, ebx                ; 区间号
.sections:
    cmp     ebx, SECTIONS
    jge     .mask_done
    bt      ecx, ebx
    jnc     .next_bit
    mov     edi, dword [rsi + rbx*4]
    inc     edi
    add     eax, edi                ; cost += alice[i] + 1
    add     edx, ebx                ; score += i
.next_bit:
    inc     ebx
    jmp     .sections
.mask_done:
    cmp     eax, r11d
    ja      .next_mask
    cmp     edx, r8d
    jbe     .next_mask
    mov     r8d, edx
    mov     r9d, ecx
.next_mask:
    inc     ecx
    cmp     ecx, MAXMASK
    jl      .mask_loop

    ; 构造结果
    lea     r12, [rel aa_out]
    xor     eax, eax
.zero:
    cmp     eax, SECTIONS
    jge     .zero_done
    mov     dword [r12 + rax*4], 0
    inc     eax
    jmp     .zero
.zero_done:
    xor     ebx, ebx                ; 区间号
    xor     edi, edi                ; 已用箭数
.build:
    cmp     ebx, SECTIONS
    jge     .build_done
    bt      r9d, ebx
    jnc     .skip_build
    mov     eax, dword [rsi + rbx*4]
    inc     eax
    mov     dword [r12 + rbx*4], eax
    add     edi, eax
.skip_build:
    inc     ebx
    jmp     .build
.build_done:
    mov     eax, r11d
    sub     eax, edi                ; 剩余箭数
    test    eax, eax
    jz      .no_left
    mov     edx, r9d
    test    edx, edx
    jz      .dump_first
    bsf     ecx, edx
    add     dword [r12 + rcx*4], eax
    jmp     .no_left
.dump_first:
    add     dword [r12], eax        ; 一个区都没赢：全放进 0 区（0 分）
.no_left:
    mov     rax, r12
    mov     dword [r10], SECTIONS
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
