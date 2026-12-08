; LeetCode 3410. Maximize Subarray Sum After Removing All Occurrences of One Element
; long long maxSubarraySum(int *nums, int numsSize)
; 设前缀和 P[i]，删除值 v 后子数组 (j, i] 的和为
;   (P[i] - v * cnt_v(i)) - (P[j] - v * cnt_v(j))。
; 对每个出现过的 v 维护 Q_v 的最小前缀，扫描时交替更新：
;   low2v[v] = min(low2v[v], low) + v
;   low2     = min(low2, low2v[v])
;   low      = min(low, P[i])
; 答案取 P[i] - min(low, low2)。
; 每个 v 的状态按下标存放，先排序去重再用二分查找定位。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 8
msa_vals:
    resq 100005
msa_low:
    resq 100005

section .text
global maxSubarraySum
maxSubarraySum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32
    mov     r12d, esi                   ; n
    mov     r13, rdi                    ; nums
    lea     r14, [rel msa_vals]
    lea     r15, [rel msa_low]
    xor     ecx, ecx
.copy:
    cmp     ecx, r12d
    jge     .copied
    movsxd  rax, dword [r13 + rcx * 4]
    mov     qword [r14 + rcx * 8], rax
    inc     ecx
    jmp     .copy
.copied:
    mov     rdi, r14
    mov     esi, r12d
    call    hs64
    ; 就地紧凑成去重升序数组
    xor     ecx, ecx
    xor     ebp, ebp                    ; d
.compact:
    cmp     ecx, r12d
    jge     .compacted
    mov     rax, qword [r14 + rcx * 8]
    test    ecx, ecx
    jz      .keep
    mov     rdx, qword [r14 + rcx * 8 - 8]
    cmp     rax, rdx
    je      .skip
.keep:
    mov     qword [r14 + rbp * 8], rax
    inc     ebp
.skip:
    inc     ecx
    jmp     .compact
.compacted:
    xor     ecx, ecx
.init:
    cmp     ecx, ebp
    jge     .inited
    mov     rax, 0x7fffffffffffffff
    mov     qword [r15 + rcx * 8], rax
    inc     ecx
    jmp     .init
.inited:
    movsxd  rax, dword [r13]
    mov     qword [rsp], rax            ; ps
    mov     qword [rsp + 8], rax        ; largest
    mov     qword [rsp + 16], 0         ; low
    mov     qword [rsp + 24], 0         ; low2
    mov     ebx, 1
.loop:
    cmp     ebx, r12d
    jge     .done
    movsxd  rsi, dword [r13 + rbx * 4]  ; v
    xor     r9d, r9d
    lea     r10d, [rbp - 1]
.bs:
    cmp     r9d, r10d
    jg      .next
    lea     r11d, [r9 + r10]
    sar     r11d, 1
    mov     rax, qword [r14 + r11 * 8]
    cmp     rax, rsi
    je      .idx
    jl      .bs_right
    lea     r10d, [r11 - 1]
    jmp     .bs
.bs_right:
    lea     r9d, [r11 + 1]
    jmp     .bs
.idx:
    mov     rax, qword [r15 + r11 * 8]  ; low2v
    mov     rcx, qword [rsp + 16]       ; low
    cmp     rax, rcx
    jle     .t_ok
    mov     rax, rcx
.t_ok:
    add     rax, rsi
    mov     qword [r15 + r11 * 8], rax
    mov     rcx, qword [rsp + 24]
    cmp     rax, rcx
    jge     .l2
    mov     qword [rsp + 24], rax
.l2:
    mov     rcx, qword [rsp]            ; ps
    mov     rax, qword [rsp + 16]
    cmp     rax, rcx
    jle     .l1
    mov     qword [rsp + 16], rcx
.l1:
    mov     rax, qword [rsp]
    add     rax, rsi
    mov     qword [rsp], rax
    mov     rcx, qword [rsp + 16]
    mov     rdx, qword [rsp + 24]
    cmp     rcx, rdx
    jle     .m
    mov     rcx, rdx
.m:
    mov     rax, qword [rsp]
    sub     rax, rcx
    cmp     rax, qword [rsp + 8]
    jle     .next
    mov     qword [rsp + 8], rax
.next:
    inc     ebx
    jmp     .loop
.done:
    mov     rax, qword [rsp + 8]
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; hs64: 升序堆排序，rdi = qword 数组，esi = 元素个数
hs64:
    push    rbx
    mov     r11d, esi
    cmp     r11d, 2
    jl      .hdone
    mov     ebx, r11d
    sar     ebx, 1
    dec     ebx
.hbuild:
    js      .hext_start
    mov     r9d, ebx
    mov     r10d, r11d
    call    hs64_sift
    dec     ebx
    jmp     .hbuild
.hext_start:
    mov     ebx, r11d
    dec     ebx
.hext:
    test    ebx, ebx
    jle     .hdone
    mov     rax, qword [rdi]
    mov     rcx, qword [rdi + rbx * 8]
    mov     qword [rdi], rcx
    mov     qword [rdi + rbx * 8], rax
    xor     r9d, r9d
    mov     r10d, ebx
    call    hs64_sift
    dec     ebx
    jmp     .hext
.hdone:
    pop     rbx
    ret

; rdi = 数组，r9d = 下沉起点，r10d = 堆大小
hs64_sift:
.sloop:
    lea     eax, [r9 + r9 + 1]
    cmp     eax, r10d
    jge     .sret
    lea     edx, [rax + 1]
    cmp     edx, r10d
    jge     .schild
    mov     rcx, qword [rdi + rax * 8]
    mov     rsi, qword [rdi + rdx * 8]
    cmp     rsi, rcx
    jle     .schild
    mov     eax, edx
.schild:
    mov     rcx, qword [rdi + rax * 8]
    mov     rdx, qword [rdi + r9 * 8]
    cmp     rcx, rdx
    jle     .sret
    mov     qword [rdi + r9 * 8], rcx
    mov     qword [rdi + rax * 8], rdx
    mov     r9d, eax
    jmp     .sloop
.sret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
