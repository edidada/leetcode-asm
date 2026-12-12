; LeetCode 923. 3Sum With Multiplicity
; int threeSumMulti(int* arr, int arrSize, int target)
;
; 值域只有 0..100：先统计各值出现次数，再枚举 a<=b<=c 用组合数计算方案数。

%define MOD 1000000007

section .bss
align 4
cnt: resd 101

section .text
global threeSumMulti
threeSumMulti:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx

    lea     rdi, [rel cnt]
    xor     eax, eax
    xor     ecx, ecx
.z:
    cmp     ecx, 101
    jge     .zd
    mov     [rdi + rcx*4], eax
    inc     ecx
    jmp     .z
.zd:
    xor     ecx, ecx
.stat:
    cmp     ecx, r12d
    jge     .statd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    movsxd  rdx, edx
    lea     rdi, [rel cnt]
    inc     dword [rdi + rdx*4]
    inc     ecx
    jmp     .stat
.statd:
    xor     r14, r14           ; 答案
    xor     ebp, ebp           ; a
.la:
    cmp     ebp, 101
    jge     .done
    lea     rdi, [rel cnt]
    movsxd  rax, ebp
    mov     r8d, [rdi + rax*4]   ; cnt[a]
    test    r8d, r8d
    jz      .lanext
    mov     r15d, ebp            ; b
.lb:
    cmp     r15d, 101
    jge     .lanext
    movsxd  rax, r15d
    mov     r9d, [rdi + rax*4]    ; cnt[b]
    test    r9d, r9d
    jz      .lbnext
    mov     ecx, r13d
    sub     ecx, ebp
    sub     ecx, r15d            ; c = target - a - b
    cmp     ecx, r15d
    jl      .lbnext
    cmp     ecx, 100
    jg      .lbnext
    movsxd  rax, ecx
    mov     r10d, [rdi + rax*4]   ; cnt[c]
    test    r10d, r10d
    jz      .lbnext
    ; 组合数
    cmp     ebp, r15d
    je      .ab_same
    cmp     r15d, ecx
    je      .bc_same
    ; 三个都不同：cnt[a]*cnt[b]*cnt[c]
    mov     rax, r8
    imul    rax, r9
    imul    rax, r10
    jmp     .acc
.ab_same:
    cmp     r15d, ecx
    jne     .ab_same_c_diff
    ; 三个相同：C(n,3)
    mov     rax, r8
    mov     edx, r8d
    dec     edx
    imul    rax, rdx
    mov     edx, r8d
    sub     edx, 2
    imul    rax, rdx
    mov     ecx, 6
    xor     edx, edx
    div     rcx
    jmp     .acc
.ab_same_c_diff:
    ; a==b, c 不同：C(cnt[a],2)*cnt[c]
    mov     rax, r8
    mov     edx, r8d
    dec     edx
    imul    rax, rdx
    shr     rax, 1
    imul    rax, r10
    jmp     .acc
.bc_same:
    ; b==c, a 不同：cnt[a]*C(cnt[b],2)
    mov     rax, r9
    mov     edx, r9d
    dec     edx
    imul    rax, rdx
    shr     rax, 1
    imul    rax, r8
.acc:
    add     r14, rax
    mov     rax, r14
    xor     edx, edx
    mov     rcx, MOD
    div     rcx
    mov     r14, rdx
.lbnext:
    inc     r15d
    jmp     .lb
.lanext:
    inc     ebp
    jmp     .la
.done:
    mov     eax, r14d
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits