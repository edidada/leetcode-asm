; LeetCode 1125. Smallest Sufficient Team
; int* smallestSufficientTeam(char** req_skills, int rs, char*** people, int ps,
;                             int* peopleColSize, int* returnSize)
;
; 技能数 <= 16，把每个人的技能压成位掩码，做「覆盖状态」DP：
; dp[mask] = 覆盖 mask 所需最少人数，prev/who 记录转移，最后回溯出人员列表。

extern malloc

section .bss
align 8
st_mask: resd 64
st_dp:   resd 65540
st_prev: resd 65540
st_who:  resd 65540
st_out:  resd 64

section .text

; rdi, rsi -> eax = 1 若字符串相同（只破坏 rax, rcx, rdx）
st_same:
    xor     ecx, ecx
.l:
    mov     al, [rdi + rcx]
    mov     dl, [rsi + rcx]
    cmp     al, dl
    jne     .no
    test    al, al
    je      .yes
    inc     ecx
    jmp     .l
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

global smallestSufficientTeam
smallestSufficientTeam:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi                  ; req_skills
    mov     r12d, esi                 ; rs
    mov     r13, rdx                  ; people
    mov     r14d, ecx                 ; ps
    mov     r15, r8                   ; peopleColSize
    mov     [rsp], r9                 ; returnSize

    ; 每个人技能掩码
    xor     ebp, ebp
.p1:
    cmp     ebp, r14d
    jge     .p1d
    movsxd  rax, ebp
    mov     rax, [r13 + rax*8]        ; people[p]
    mov     [rsp + 16], rax
    movsxd  rax, ebp
    mov     eax, [r15 + rax*4]        ; 该人技能数
    mov     [rsp + 24], eax
    xor     r10d, r10d                ; mask
    mov     dword [rsp + 32], 0       ; k
.k1:
    mov     eax, [rsp + 32]
    cmp     eax, [rsp + 24]
    jge     .k1d
    mov     rcx, [rsp + 16]
    movsxd  rdx, eax
    mov     rdi, [rcx + rdx*8]        ; 技能名
    xor     r11d, r11d                ; j
.j1:
    cmp     r11d, r12d
    jge     .jn
    movsxd  rax, r11d
    mov     rsi, [rbx + rax*8]
    call    st_same
    test    eax, eax
    jnz     .hit
    inc     r11d
    jmp     .j1
.hit:
    mov     ecx, r11d
    mov     edx, 1
    shl     edx, cl
    or      r10d, edx
.jn:
    inc     dword [rsp + 32]
    jmp     .k1
.k1d:
    lea     rcx, [rel st_mask]
    movsxd  rax, ebp
    mov     [rcx + rax*4], r10d
    inc     ebp
    jmp     .p1
.p1d:
    ; dp 初始化
    mov     eax, 1
    mov     ecx, r12d
    shl     eax, cl                   ; total = 1 << rs
    mov     [rsp + 8], eax
    lea     rdi, [rel st_dp]
    mov     ecx, eax
    mov     eax, 0x3f3f3f3f
    rep stosd
    mov     dword [rel st_dp], 0

    ; DP：dp[nm] = min(dp[nm], dp[mask] + 1)
    xor     ebp, ebp
.m1:
    cmp     ebp, [rsp + 8]
    jge     .m1d
    lea     rcx, [rel st_dp]
    mov     eax, [rcx + rbp*4]
    cmp     eax, 0x3f3f3f3f
    je      .m1n
    xor     r11d, r11d
.m2:
    cmp     r11d, r14d
    jge     .m2d
    lea     rcx, [rel st_mask]
    movsxd  rdx, r11d
    mov     edx, [rcx + rdx*4]
    or      edx, ebp                  ; nm
    cmp     edx, ebp
    je      .m2n
    lea     rcx, [rel st_dp]
    movsxd  rsi, edx
    mov     r8d, [rcx + rsi*4]
    mov     r9d, eax
    inc     r9d
    cmp     r8d, r9d
    jle     .m2n
    mov     [rcx + rsi*4], r9d
    lea     rcx, [rel st_prev]
    mov     [rcx + rsi*4], ebp
    lea     rcx, [rel st_who]
    mov     [rcx + rsi*4], r11d
.m2n:
    inc     r11d
    jmp     .m2
.m2d:
.m1n:
    inc     ebp
    jmp     .m1
.m1d:
    ; 回溯
    mov     ebp, [rsp + 8]
    dec     ebp
    xor     r12d, r12d                ; 结果人数
.bt:
    test    ebp, ebp
    jz      .btd
    lea     rcx, [rel st_who]
    mov     eax, [rcx + rbp*4]
    lea     rcx, [rel st_out]
    movsxd  rdx, r12d
    mov     [rcx + rdx*4], eax
    inc     r12d
    lea     rcx, [rel st_prev]
    mov     ebp, [rcx + rbp*4]
    jmp     .bt
.btd:
    mov     edi, r12d
    shl     edi, 2
    call    malloc wrt ..plt
    mov     rbx, rax
    xor     ecx, ecx
.o1:
    cmp     ecx, r12d
    jge     .o1d
    lea     rsi, [rel st_out]
    movsxd  rdx, ecx
    mov     edx, [rsi + rdx*4]
    movsxd  rsi, ecx
    mov     [rbx + rsi*4], edx
    inc     ecx
    jmp     .o1
.o1d:
    mov     rcx, [rsp]
    mov     [rcx], r12d
    mov     rax, rbx
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
