; LeetCode 4133. Longest Mirror Subsequence
; int longestMirrorSubsequence(int *nums, int numsSize)
;
; 镜像子序列 = 前 k 个元素与后 k 个元素和相等（奇数长度时中间元素不计入）。
; |nums[i]| <= 20、n <= 50，所以子集和的取值范围是 [-1000, 1000]，平移到 [0, 2000]。
;
; A[i][s] 的第 c 个二进制位 = 「用前 i 个元素能选出恰好 c 个、和为 s」
; B[i][s] 的第 c 个二进制位 = 「用第 i..n-1 个元素能选出恰好 c 个、和为 s」
; 偶数长度取 A[i][s] & B[i][s] 的最高位 c -> 2c；
; 奇数长度取 A[p][s] & B[p+1][s] 的最高位 c -> 2c+1（nums[p] 作为中间元素）。
;
; System V AMD64 ABI: rdi = nums, esi = n

default rel

%define SZ 2001                 ; 和的范围大小
%define OFF 1000                ; 0 和的偏移
%define MAXN 51                 ; n <= 50
%define STRIDE (SZ * 8)         ; 一行的字节数

section .bss
align 8
Abuf: resq MAXN*SZ
Bbuf: resq MAXN*SZ

section .text
global longestMirrorSubsequence
longestMirrorSubsequence:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; nums
    mov     r12d, esi               ; n

    ; ---- A[0] 行：只有「0 个元素、和为 0」可行 ----
    lea     rdi, [rel Abuf]
    xor     eax, eax
    mov     ecx, SZ
    rep stosq
    mov     qword [rel Abuf + OFF*8], 1

    ; ---- 前缀 DP ----
    xor     r13d, r13d              ; i
.pf_i:
    cmp     r13d, r12d
    jge     .pf_done
    movsxd  rax, r13d
    movsxd  rbp, dword [rbx + rax*4]    ; a = nums[i]
    mov     eax, r13d
    imul    eax, STRIDE
    lea     rsi, [rel Abuf]
    add     rsi, rax                ; prev = A[i]
    lea     rdi, [rsi + STRIDE]     ; cur  = A[i+1]
    xor     r14d, r14d              ; s
.pf_s:
    cmp     r14d, SZ
    jge     .pf_s_done
    movsxd  r15, r14d
    mov     r8, qword [rsi + r15*8]
    mov     eax, r14d
    sub     eax, ebp
    js      .pf_store
    movsxd  rax, eax
    mov     r9, qword [rsi + rax*8]
    shl     r9, 1
    or      r8, r9
.pf_store:
    mov     qword [rdi + r15*8], r8
    inc     r14d
    jmp     .pf_s
.pf_s_done:
    inc     r13d
    jmp     .pf_i
.pf_done:

    ; ---- B[n] 行 ----
    mov     eax, r12d
    imul    eax, STRIDE
    lea     rdi, [rel Bbuf]
    add     rdi, rax
    xor     eax, eax
    mov     ecx, SZ
    rep stosq
    mov     eax, r12d
    imul    eax, STRIDE
    lea     rcx, [rel Bbuf]
    add     rcx, rax
    mov     qword [rcx + OFF*8], 1

    ; ---- 后缀 DP ----
    mov     r13d, r12d
    dec     r13d
.sf_i:
    cmp     r13d, 0
    jl      .sf_done
    movsxd  rax, r13d
    movsxd  rbp, dword [rbx + rax*4]
    mov     eax, r13d
    inc     eax
    imul    eax, STRIDE
    lea     rsi, [rel Bbuf]
    add     rsi, rax                ; next = B[i+1]
    mov     eax, r13d
    imul    eax, STRIDE
    lea     rdi, [rel Bbuf]
    add     rdi, rax                ; cur = B[i]
    xor     r14d, r14d
.sf_s:
    cmp     r14d, SZ
    jge     .sf_s_done
    movsxd  r15, r14d
    mov     r8, qword [rsi + r15*8]
    mov     eax, r14d
    sub     eax, ebp
    js      .sf_store
    movsxd  rax, eax
    mov     r9, qword [rsi + rax*8]
    shl     r9, 1
    or      r8, r9
.sf_store:
    mov     qword [rdi + r15*8], r8
    inc     r14d
    jmp     .sf_s
.sf_s_done:
    dec     r13d
    jmp     .sf_i
.sf_done:

    ; ---- 偶数长度 ----
    mov     r13d, 1                 ; best（长度为 1 的子序列一定合法）
    xor     r14d, r14d              ; i
.ev_i:
    cmp     r14d, r12d
    jg      .ev_done
    mov     eax, r14d
    imul    eax, STRIDE
    lea     rsi, [rel Abuf]
    add     rsi, rax
    lea     rdi, [rel Bbuf]
    add     rdi, rax
    xor     r15d, r15d
.ev_s:
    cmp     r15d, SZ
    jge     .ev_s_done
    movsxd  rax, r15d
    mov     r8, qword [rsi + rax*8]
    and     r8, qword [rdi + rax*8]
    jz      .ev_next
    bsr     r9, r8
    add     r9d, r9d
    cmp     r9d, r13d
    jle     .ev_next
    mov     r13d, r9d
.ev_next:
    inc     r15d
    jmp     .ev_s
.ev_s_done:
    inc     r14d
    jmp     .ev_i
.ev_done:

    ; ---- 奇数长度 ----
    xor     r14d, r14d
.od_p:
    cmp     r14d, r12d
    jge     .od_done
    mov     eax, r14d
    imul    eax, STRIDE
    lea     rsi, [rel Abuf]
    add     rsi, rax
    lea     rdi, [rel Bbuf]
    add     rdi, rax
    add     rdi, STRIDE             ; B[p+1]
    xor     r15d, r15d
.od_s:
    cmp     r15d, SZ
    jge     .od_s_done
    movsxd  rax, r15d
    mov     r8, qword [rsi + rax*8]
    and     r8, qword [rdi + rax*8]
    jz      .od_next
    bsr     r9, r8
    add     r9d, r9d
    inc     r9d
    cmp     r9d, r13d
    jle     .od_next
    mov     r13d, r9d
.od_next:
    inc     r15d
    jmp     .od_s
.od_s_done:
    inc     r14d
    jmp     .od_p
.od_done:

    mov     eax, r13d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
