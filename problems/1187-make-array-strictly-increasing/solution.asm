; LeetCode 1187. Make Array Strictly Increasing
; int makeArrayIncreasing(int* arr1, int n1, int* arr2, int n2)
;
; 替换只能用 arr2 里的值。把所有可能出现过的值（arr1 与 arr2 的元素）
; 排序去重作为候选值域 vals，并给每个值标记「是否来自 arr2」。
;
; dp[v] = 处理到当前位置、且当前取值为 vals[v] 时的最少替换次数。
; 转移要求严格递增，用前缀最小值 pre[v] = min(dp[0..v-1])：
;   vals[v] == arr1[i]  -> 保留原值，代价 0
;   vals[v] 在 arr2 里   -> 替换成它，代价 1
;   否则                -> 不可取

section .bss
align 4
msi_vals: resd 4005
msi_dp:   resd 4005
msi_pre:  resd 4005
msi_b:    resd 2005
msi_flag: resb 4005

section .text
global makeArrayIncreasing
makeArrayIncreasing:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi
    mov     [rsp], rdx
    mov     [rsp + 8], rcx

    lea     r13, [rel msi_vals]
    xor     ebp, ebp
    xor     ecx, ecx
.cp1:
    cmp     ecx, r12d
    jge     .cp2
    movsxd  r10, ecx
    mov     eax, [rbx + r10*4]
    movsxd  r10, ebp
    mov     [r13 + r10*4], eax
    inc     ebp
    inc     ecx
    jmp     .cp1
.cp2:
    mov     rdx, [rsp]
    mov     ecx, [rsp + 8]
    xor     eax, eax
.cp3:
    cmp     eax, ecx
    jge     .cpd
    movsxd  r10, eax
    mov     r11d, [rdx + r10*4]
    movsxd  r10, ebp
    mov     [r13 + r10*4], r11d
    inc     ebp
    inc     eax
    jmp     .cp3
.cpd:
    ; 排序 vals（插入排序）
    mov     ecx, 1
.si:
    cmp     ecx, ebp
    jge     .sid
    movsxd  r10, ecx
    mov     edx, [r13 + r10*4]
    mov     r8d, ecx
.sh:
    test    r8d, r8d
    jle     .shd
    movsxd  r10, r8d
    mov     r9d, [r13 + r10*4 - 4]
    cmp     r9d, edx
    jle     .shd
    mov     [r13 + r10*4], r9d
    dec     r8d
    jmp     .sh
.shd:
    movsxd  r10, r8d
    mov     [r13 + r10*4], edx
    inc     ecx
    jmp     .si
.sid:
    ; 去重
    xor     ecx, ecx
    xor     edx, edx
.dd:
    cmp     ecx, ebp
    jge     .ddd
    movsxd  r10, ecx
    mov     r8d, [r13 + r10*4]
    test    edx, edx
    jz      .keep
    movsxd  r10, edx
    cmp     r8d, [r13 + r10*4 - 4]
    je      .dn
.keep:
    movsxd  r10, edx
    mov     [r13 + r10*4], r8d
    inc     edx
.dn:
    inc     ecx
    jmp     .dd
.ddd:
    mov     r14d, edx

    ; 把 arr2 单独排序去重放进 msi_b
    lea     r11, [rel msi_b]
    mov     rdx, [rsp]
    mov     ecx, [rsp + 8]
    xor     eax, eax
.bcp:
    cmp     eax, ecx
    jge     .bcpd
    movsxd  r10, eax
    mov     r9d, [rdx + r10*4]
    mov     [r11 + r10*4], r9d
    inc     eax
    jmp     .bcp
.bcpd:
    mov     ebp, [rsp + 8]
    mov     ecx, 1
.bsi:
    cmp     ecx, ebp
    jge     .bsid
    movsxd  r10, ecx
    mov     edx, [r11 + r10*4]
    mov     r8d, ecx
.bsh:
    test    r8d, r8d
    jle     .bshd
    movsxd  r10, r8d
    mov     r9d, [r11 + r10*4 - 4]
    cmp     r9d, edx
    jle     .bshd
    mov     [r11 + r10*4], r9d
    dec     r8d
    jmp     .bsh
.bshd:
    movsxd  r10, r8d
    mov     [r11 + r10*4], edx
    inc     ecx
    jmp     .bsi
.bsid:
    xor     ecx, ecx
    xor     edx, edx
.bdd:
    cmp     ecx, ebp
    jge     .bddd
    movsxd  r10, ecx
    mov     r8d, [r11 + r10*4]
    test    edx, edx
    jz      .bkeep
    movsxd  r10, edx
    cmp     r8d, [r11 + r10*4 - 4]
    je      .bdn
.bkeep:
    movsxd  r10, edx
    mov     [r11 + r10*4], r8d
    inc     edx
.bdn:
    inc     ecx
    jmp     .bdd
.bddd:
    mov     [rsp + 16], edx      ; nb

    ; 标记每个候选值是否来自 arr2
    lea     r15, [rel msi_flag]
    xor     edx, edx
.fv:
    cmp     edx, r14d
    jge     .fvd
    movsxd  r10, edx
    mov     eax, [r13 + r10*4]
    xor     ecx, ecx
    mov     r8d, [rsp + 16]
.fb:
    cmp     ecx, r8d
    jge     .fnf
    mov     r9d, ecx
    add     r9d, r8d
    sar     r9d, 1
    movsxd  r10, r9d
    lea     r11, [rel msi_b]
    mov     r11d, [r11 + r10*4]
    cmp     r11d, eax
    je      .fnd
    jl      .fbl
    mov     r8d, r9d
    jmp     .fb
.fbl:
    lea     ecx, [r9d + 1]
    jmp     .fb
.fnd:
    movsxd  r10, edx
    mov     byte [r15 + r10], 1
    inc     edx
    jmp     .fv
.fnf:
    movsxd  r10, edx
    mov     byte [r15 + r10], 0
    inc     edx
    jmp     .fv
.fvd:

    ; dp 初始化：只有 vals[v] == arr1[0] 可零代价，其余无穷
    lea     r15, [rel msi_dp]
    mov     eax, [rbx]
    xor     edx, edx
    lea     r8, [rel msi_flag]
.init:
    cmp     edx, r14d
    jge     .initd
    movsxd  r10, edx
    mov     ecx, 0
    cmp     [r13 + r10*4], eax
    je      .initn
    mov     ecx, 1000000000
    cmp     byte [r8 + r10], 0
    je      .initn
    mov     ecx, 1
.initn:
    mov     [r15 + r10*4], ecx
    inc     edx
    jmp     .init
.initd:

    lea     r11, [rel msi_pre]
    lea     rax, [rel msi_flag]
    mov     [rsp + 24], rax
    mov     ebp, 1
.row:
    cmp     ebp, r12d
    jge     .rowd

    ; pre[v] = min(dp[0..v-1])，pre[0] 视为无穷
    mov     r9d, 1000000000
    xor     edx, edx
.pm:
    cmp     edx, r14d
    jge     .pmd
    movsxd  r10, edx
    mov     [r11 + r10*4], r9d
    mov     eax, [r15 + r10*4]
    cmp     eax, r9d
    jge     .pmn
    mov     r9d, eax
.pmn:
    inc     edx
    jmp     .pm
.pmd:
    movsxd  r10, ebp
    mov     r9d, [rbx + r10*4]
    mov     r8, [rsp + 24]

    ; 逐值转移
    xor     edx, edx
.nd:
    cmp     edx, r14d
    jge     .ndd
    movsxd  r10, edx
    mov     ecx, [r11 + r10*4]
    mov     eax, 1000000000
    cmp     [r13 + r10*4], r9d
    jne     .nrepl
    mov     eax, ecx
    jmp     .nst
.nrepl:
    cmp     byte [r8 + r10], 0
    je      .nst
    mov     eax, ecx
    inc     eax
.nst:
    mov     [r15 + r10*4], eax
    inc     edx
    jmp     .nd
.ndd:
    inc     ebp
    jmp     .row
.rowd:
    xor     eax, eax
    mov     ecx, 1000000000
    xor     edx, edx
.mn:
    cmp     edx, r14d
    jge     .mnd
    movsxd  r10, edx
    mov     r10d, [r15 + r10*4]
    cmp     r10d, ecx
    jge     .mnn
    mov     ecx, r10d
.mnn:
    inc     edx
    jmp     .mn
.mnd:
    mov     eax, ecx
    cmp     eax, 1000000000
    jl      .fin
    mov     eax, -1
.fin:
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
