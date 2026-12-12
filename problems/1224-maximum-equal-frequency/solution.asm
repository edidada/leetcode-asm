; LeetCode 1224. Maximum Equal Frequency
; int maxEqualFreq(int* nums, int numsSize)
;
; cnt[v]   = 值 v 出现次数
; fc[k]    = 恰好出现 k 次的值有多少个
; maxf     = 当前最大出现次数
; 前缀长度 len 合法当且仅当：
;   1) maxf == 1
;   2) fc[maxf]*maxf + 1 == len           删掉一个出现 maxf 次的值中的一个
;   3) fc[maxf] == 1 且 fc[maxf-1]*(maxf-1) + maxf == len   把该值整组删掉

section .bss
align 16
cnt_v:  resd 100001
fc_t:   resd 100002

section .text
global maxEqualFreq
maxEqualFreq:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r12d, esi

    lea     rdi, [rel cnt_v]
    mov     ecx, 100001
    xor     eax, eax
    rep stosd
    lea     rdi, [rel fc_t]
    mov     ecx, 100002
    rep stosd

    lea     r13, [rel cnt_v]
    lea     r14, [rel fc_t]
    xor     r15d, r15d                ; maxf
    xor     r8d, r8d                  ; i
    xor     r9d, r9d                  ; ans
.l:
    cmp     r8d, r12d
    jge     .done
    mov     eax, [rbx + r8*4]
    mov     ecx, [r13 + rax*4]
    test    ecx, ecx
    jz      .noold
    dec     dword [r14 + rcx*4]
.noold:
    inc     ecx
    mov     [r13 + rax*4], ecx
    inc     dword [r14 + rcx*4]
    cmp     ecx, r15d
    jle     .nomax
    mov     r15d, ecx
.nomax:
    lea     edx, [r8d+1]              ; len
    cmp     r15d, 1
    jne     .c2
    mov     r9d, edx
    jmp     .nxt
.c2:
    mov     eax, [r14 + r15*4]
    imul    eax, r15d
    inc     eax
    cmp     eax, edx
    jne     .c3
    mov     r9d, edx
    jmp     .nxt
.c3:
    mov     eax, [r14 + r15*4]
    cmp     eax, 1
    jne     .nxt
    lea     eax, [r15d-1]
    mov     ecx, [r14 + rax*4]
    imul    ecx, eax
    add     ecx, r15d
    cmp     ecx, edx
    jne     .nxt
    mov     r9d, edx
.nxt:
    inc     r8d
    jmp     .l
.done:
    mov     eax, r9d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits