; LeetCode 3788. Maximum Score of a Split
; long long maximumScore(int *nums, int numsSize)
; 预处理后缀最小值，再边扫边累加前缀和，逐切分点取 prefixSum - suffixMin 的最大值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 8
suf_min:    resq 100005

section .text
global maximumScore
maximumScore:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    lea     r14, [rel suf_min]

    movsxd  rax, r13d
    dec     rax
    movsxd  r8, dword [r12 + rax*4]
    mov     [r14 + rax*8], r8
    dec     rax
.back:
    test    rax, rax
    js      .prep
    movsxd  r8, dword [r12 + rax*4]
    mov     r9, [r14 + rax*8 + 8]
    cmp     r8, r9
    jge     .keep
    mov     r9, r8
.keep:
    mov     [r14 + rax*8], r9
    dec     rax
    jmp     .back

.prep:
    xor     r8, r8                  ; 前缀和
    mov     r9, 0x8000000000000000  ; 答案初值
    xor     ecx, ecx
.loop:
    mov     eax, r13d
    dec     eax
    cmp     ecx, eax
    jge     .fin
    movsxd  rax, ecx
    movsxd  rdx, dword [r12 + rax*4]
    add     r8, rdx
    mov     rdx, [r14 + rax*8 + 8]
    mov     r10, r8
    sub     r10, rdx
    cmp     r10, r9
    jle     .next
    mov     r9, r10
.next:
    inc     ecx
    jmp     .loop
.fin:
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits