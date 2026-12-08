; LeetCode 3316. Find Maximum Removals From Source String
; int maxRemovals(char *source, char *pattern, int *targetIndices, int targetIndicesSize)
; 一维 DP 滚动数组：dp[j] 表示匹配了 pattern 前 j 个字符时最多删除的字符数。
; 从后往前更新，匹配可选择“跳过/删除当前字符”或“用当前字符匹配 pattern[j-1]”。
;
; System V AMD64 ABI: rdi = source, rsi = pattern, rdx = targetIndices,
;                     ecx = targetIndicesSize

default rel

section .bss
align 4
t3316_removable:
    resb 5005
t3316_dp:
    resd 5005

section .text
global maxRemovals
maxRemovals:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; source
    mov     r13, rsi                ; pattern
    mov     r14, rdx                ; targetIndices
    mov     r15d, ecx               ; targetIndicesSize

    ; 计算 source 长度 -> ebx
    xor     ebx, ebx
.slen:
    cmp     byte [r12 + rbx], 0
    je      .slen_done
    inc     ebx
    jmp     .slen
.slen_done:
    ; 计算 pattern 长度 -> ebp
    xor     ebp, ebp
.plen:
    cmp     byte [r13 + rbp], 0
    je      .plen_done
    inc     ebp
    jmp     .plen
.plen_done:
    ; 清空可删除标记
    lea     r8, [rel t3316_removable]
    mov     rdi, r8
    xor     eax, eax
    mov     ecx, ebx
    rep stosb

    ; 标记 targetIndices
    xor     ecx, ecx
.mark:
    cmp     ecx, r15d
    jge     .init_dp
    movsxd  rax, dword [r14 + rcx*4]
    mov     byte [r8 + rax], 1
    inc     ecx
    jmp     .mark

    ; dp[0] = 0，其余为负无穷
.init_dp:
    lea     r9, [rel t3316_dp]
    mov     dword [r9], 0
    mov     ecx, 1
.init:
    cmp     ecx, ebp
    jg      .rows
    mov     dword [r9 + rcx*4], -1000000
    inc     ecx
    jmp     .init

.rows:
    mov     r10d, 1                 ; i
.rowloop:
    cmp     r10d, ebx
    jg      .finish
    movzx   eax, byte [r12 + r10 - 1]   ; 当前字符
    movzx   r11d, byte [r8 + r10 - 1]   ; 是否可删除
    mov     edx, r10d
    cmp     edx, ebp
    jle     .jmax_ok
    mov     edx, ebp
.jmax_ok:
.jloop:
    test    edx, edx
    js      .next_row
    mov     esi, dword [r9 + rdx*4]
    add     esi, r11d                   ; 跳过（若可删除则删除）
    test    edx, edx
    jz      .store
    movzx   ecx, byte [r13 + rdx - 1]
    cmp     ecx, eax
    jne     .store
    mov     ecx, dword [r9 + rdx*4 - 4]
    cmp     ecx, esi
    jle     .store
    mov     esi, ecx
.store:
    mov     dword [r9 + rdx*4], esi
    dec     edx
    jmp     .jloop
.next_row:
    inc     r10d
    jmp     .rowloop

.finish:
    mov     eax, dword [r9 + rbp*4]
    test    eax, eax
    jns     .fin
    xor     eax, eax
.fin:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
