; LeetCode 1898. Maximum Number of Removable Characters
; int maximumRemovals(char *s, char *p, int *removable, int removableSize)
; 二分删除的个数 m。对每个 m，把 removable 的前 m 个下标打上时间戳标记，
; 然后在 s 中跳过这些位置，判断 p 是否仍是子序列。
; 时间戳避免每次清空标记数组。
;
; System V AMD64 ABI: rdi = s, rsi = p, rdx = removable, ecx = removableSize,
;                     返回值 eax

default rel

section .bss
align 4
mr_mark:
    resd 100001
mr_stamp:
    resd 1
mr_slen:
    resd 1
mr_plen:
    resd 1

section .text
global maximumRemovals
maximumRemovals:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    mov     r13, rsi                ; p
    mov     r14, rdx                ; removable
    mov     r15d, ecx               ; removableSize

    xor     eax, eax
.len_s:
    cmp     byte [r12 + rax], 0
    je      .len_s_done
    inc     eax
    jmp     .len_s
.len_s_done:
    mov     dword [rel mr_slen], eax

    xor     eax, eax
.len_p:
    cmp     byte [r13 + rax], 0
    je      .len_p_done
    inc     eax
    jmp     .len_p
.len_p_done:
    mov     dword [rel mr_plen], eax

    ; 清空本次可能用到的标记
    lea     rdi, [rel mr_mark]
    xor     eax, eax
    mov     ecx, dword [rel mr_slen]
    rep     stosd

    xor     ebx, ebx                ; 时间戳
    xor     r8d, r8d                ; lo
    mov     r9d, r15d               ; hi
    xor     r10d, r10d              ; ans
.bs:
    cmp     r8d, r9d
    jg      .bs_done
    lea     eax, [r8 + r9]
    shr     eax, 1
    mov     r11d, eax               ; mid
    inc     ebx
    mov     dword [rel mr_stamp], ebx
    call    .check
    test    eax, eax
    jz      .no
    mov     r10d, r11d
    lea     r8d, [r11 + 1]
    jmp     .bs
.no:
    lea     r9d, [r11 - 1]
    jmp     .bs
.bs_done:
    mov     eax, r10d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; 检查删除前 eax 个下标后，p 是否为 s 的子序列
.check:
    push    r8
    push    r9
    push    r10
    push    r11

    lea     rdi, [rel mr_mark]
    mov     ecx, dword [rel mr_stamp]
    xor     edx, edx
.mark:
    cmp     edx, eax
    jge     .subseq
    mov     esi, dword [r14 + rdx*4]
    mov     dword [rdi + rsi*4], ecx
    inc     edx
    jmp     .mark

.subseq:
    xor     edx, edx                ; s 下标
    xor     esi, esi                ; p 下标
    mov     r8d, dword [rel mr_slen]
    mov     r9d, dword [rel mr_plen]
.seq:
    cmp     edx, r8d
    jge     .fail
    cmp     dword [rdi + rdx*4], ecx
    je      .skip
    mov     al, byte [r12 + rdx]
    cmp     al, byte [r13 + rsi]
    jne     .skip
    inc     esi
    cmp     esi, r9d
    jge     .success
.skip:
    inc     edx
    jmp     .seq
.success:
    mov     eax, 1
    jmp     .ret
.fail:
    xor     eax, eax
.ret:
    pop     r11
    pop     r10
    pop     r9
    pop     r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
