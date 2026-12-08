; LeetCode 3312. Sorted GCD Pair Queries
; int *gcdValues(int *nums, int numsSize, int *queries, int queriesSize, int *returnSize)
; 统计每个 d 的倍数出现次数 cnt[d]，则 gcd 恰为 d 的数对数为
;   C(cnt[d], 2) - sum_{k>=2} exact[k*d]
; 从大到小计算后做前缀和，每个查询二分出最小的 d 使前缀和 > query。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = queries,
;                     ecx = queriesSize, r8 = returnSize

default rel

section .bss
align 8
t3312_freq:
    resq 100001
t3312_cnt:
    resq 100001
t3312_res:
    resd 100005

section .text
global gcdValues
gcdValues:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; nums
    mov     r13d, esi               ; numsSize
    mov     r14, rdx                ; queries
    mov     r15d, ecx               ; queriesSize
    mov     rbx, r8                 ; returnSize

    ; 清空静态状态/输出缓冲
    lea     rdi, [rel t3312_freq]
    xor     eax, eax
    mov     ecx, 100001
    rep stosq

    lea     rdi, [rel t3312_cnt]
    xor     eax, eax
    mov     ecx, 100001
    rep stosq

    lea     rdi, [rel t3312_res]
    xor     eax, eax
    mov     ecx, r15d
    rep stosd

    ; 频率统计
    lea     rbp, [rel t3312_freq]
    xor     ecx, ecx
.fill:
    cmp     ecx, r13d
    jge     .desc
    movsxd  rax, dword [r12 + rcx*4]
    inc     qword [rbp + rax*8]
    inc     ecx
    jmp     .fill

    ; 从大到小计算 gcd 恰为 d 的数对数
.desc:
    lea     r9, [rel t3312_cnt]
    mov     ecx, 100000
.dloop:
    test    ecx, ecx
    jle     .prefix
    xor     edx, edx                ; cnt[d]
    mov     eax, ecx
.msum:
    cmp     eax, 100000
    jg      .msum_done
    add     rdx, qword [rbp + rax*8]
    add     eax, ecx
    jmp     .msum
.msum_done:
    mov     rax, rdx
    imul    rax, rdx
    sub     rax, rdx
    shr     rax, 1                  ; C(cnt, 2)
    lea     esi, [rcx*2]
.subloop:
    cmp     esi, 100000
    jg      .store
    sub     rax, qword [r9 + rsi*8]
    add     esi, ecx
    jmp     .subloop
.store:
    mov     qword [r9 + rcx*8], rax
    dec     ecx
    jmp     .dloop

    ; 前缀和
.prefix:
    mov     ecx, 1
    xor     rax, rax
.ploop:
    cmp     ecx, 100000
    jg      .answers
    add     rax, qword [r9 + rcx*8]
    mov     qword [r9 + rcx*8], rax
    inc     ecx
    jmp     .ploop

    ; 每个查询二分答案
.answers:
    lea     r10, [rel t3312_res]
    xor     ecx, ecx
.qloop:
    cmp     ecx, r15d
    jge     .done
    movsxd  rdx, dword [r14 + rcx*4]
    mov     eax, 1
    mov     esi, 100001
.qbs:
    cmp     eax, esi
    jge     .qfound
    lea     edi, [rax + rsi]
    shr     edi, 1
    cmp     qword [r9 + rdi*8], rdx
    jle     .go_right
    mov     esi, edi
    jmp     .qbs
.go_right:
    lea     eax, [rdi + 1]
    jmp     .qbs
.qfound:
    mov     dword [r10 + rcx*4], eax
    inc     ecx
    jmp     .qloop

.done:
    mov     dword [rbx], r15d
    mov     rax, r10
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
