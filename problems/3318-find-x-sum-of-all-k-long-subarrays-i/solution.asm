; LeetCode 3318. Find X-Sum of All K-Long Subarrays I
; int *findXSum(int *nums, int numsSize, int k, int x, int *returnSize)
; 对每个长度为 k 的窗口重新统计频率，再按 (频率, 数值) 选出前 x 个不同的值。
; nums[i] <= 50，因此用固定大小的频率数组即可。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, ecx = x, r8 = returnSize

default rel

section .bss
align 4
t3318_freq:
    resd 55
t3318_used:
    resb 55
t3318_res:
    resd 105

section .text
global findXSum
findXSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k
    mov     r15d, ecx               ; x
    mov     rbx, r8                 ; returnSize
    lea     r9, [rel t3318_res]

    ; 清空输出缓冲
    lea     rdi, [rel t3318_res]
    xor     eax, eax
    mov     ecx, r13d
    rep stosd

    mov     eax, r13d
    sub     eax, r14d
    inc     eax                     ; 窗口数
    test    eax, eax
    jle     .empty
    mov     dword [rbx], eax
    mov     ebp, eax
    xor     r10d, r10d              ; 窗口起点

.win:
    cmp     r10d, ebp
    jge     .done

    ; 清空频率与已选标记
    lea     r11, [rel t3318_freq]
    xor     ecx, ecx
.cf:
    cmp     ecx, 52
    jge     .cu
    mov     dword [r11 + rcx*4], 0
    inc     ecx
    jmp     .cf
.cu:
    lea     r8, [rel t3318_used]
    xor     ecx, ecx
.cu2:
    cmp     ecx, 52
    jge     .count
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .cu2

.count:
    mov     ecx, r10d
    mov     edx, r10d
    add     edx, r14d
.cnt:
    cmp     ecx, edx
    jge     .pick
    movsxd  rax, dword [r12 + rcx*4]
    inc     dword [r11 + rax*4]
    inc     ecx
    jmp     .cnt

.pick:
    xor     esi, esi                ; 当前窗口的 x-sum
    xor     edx, edx                ; 已选个数
.pt:
    cmp     edx, r15d
    jge     .store
    xor     eax, eax                ; 最佳值
    mov     ecx, 1
.scan:
    cmp     ecx, 51
    jge     .taken
    cmp     dword [r11 + rcx*4], 0
    jle     .scan_next
    cmp     byte [r8 + rcx], 0
    jne     .scan_next
    test    eax, eax
    jz      .setbest
    mov     edi, dword [r11 + rcx*4]
    cmp     edi, dword [r11 + rax*4]
    jg      .setbest
    jl      .scan_next
    cmp     ecx, eax
    jle     .scan_next
.setbest:
    mov     eax, ecx
.scan_next:
    inc     ecx
    jmp     .scan
.taken:
    test    eax, eax
    jz      .store                  ; 没有更多不同的值
    mov     byte [r8 + rax], 1
    mov     ecx, dword [r11 + rax*4]
    imul    ecx, eax
    add     esi, ecx
    inc     edx
    jmp     .pt

.store:
    mov     dword [r9 + r10*4], esi
    inc     r10d
    jmp     .win

.empty:
    mov     dword [rbx], 0
.done:
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
