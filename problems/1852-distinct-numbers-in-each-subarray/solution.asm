; LeetCode 1852. Distinct Numbers in Each Subarray
; int *distinctNumbers(int *nums, int numsSize, int k, int *returnSize)
; 固定长度 k 的滑动窗口 + 手写哈希表维护每个值在窗口内的出现次数，
; 同时记录不同值个数。返回静态数组。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, rcx = returnSize

default rel

%define HASH_SIZE 262144
%define HASH_MASK 262143

section .bss
align 4
distinct_ans:
    resd 100000
align 4
hash_keys:
    resd HASH_SIZE
hash_cnt:
    resd HASH_SIZE
align 1
hash_used:
    resb HASH_SIZE

section .text
global distinctNumbers
distinctNumbers:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16
    mov     [rsp], rcx              ; returnSize
    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k

    lea     rdi, [rel hash_used]
    xor     eax, eax
.zero:
    mov     byte [rdi + rax], 0
    inc     eax
    cmp     eax, HASH_SIZE
    jl      .zero

    xor     ebx, ebx                ; i
    xor     ebp, ebp                ; 输出数量
    xor     r15d, r15d              ; 当前窗口不同值个数
.loop:
    cmp     ebx, r13d
    jge     .done

    ; 加入 nums[i]
    mov     edi, [r12 + rbx*4]
    call    hash_slot
    lea     r10, [rel hash_cnt]
    mov     ecx, [r10 + rax*4]
    test    ecx, ecx
    jnz     .no_new
    inc     r15d
.no_new:
    inc     ecx
    mov     [r10 + rax*4], ecx

    ; 若窗口超过 k，移除 nums[i-k]
    cmp     ebx, r14d
    jl      .window
    mov     ecx, ebx
    sub     ecx, r14d
    mov     edi, [r12 + rcx*4]
    call    hash_slot
    lea     r10, [rel hash_cnt]
    mov     ecx, [r10 + rax*4]
    dec     ecx
    mov     [r10 + rax*4], ecx
    test    ecx, ecx
    jnz     .window
    dec     r15d

.window:
    mov     eax, r14d
    dec     eax
    cmp     ebx, eax
    jl      .next
    lea     r10, [rel distinct_ans]
    mov     [r10 + rbp*4], r15d
    inc     ebp

.next:
    inc     ebx
    jmp     .loop

.done:
    mov     rcx, [rsp]
    mov     [rcx], ebp
    lea     rax, [rel distinct_ans]
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; int hash_slot(int value)  返回 value 对应的槽位（必要时创建）
hash_slot:
    mov     eax, edi
    mov     ecx, 0x9E3779B1
    imul    eax, ecx
    shr     eax, 14
    lea     r8, [rel hash_used]
    lea     r9, [rel hash_keys]
    lea     r10, [rel hash_cnt]
.probe:
    cmp     byte [r8 + rax], 0
    je      .new
    cmp     dword [r9 + rax*4], edi
    je      .done
    inc     eax
    and     eax, HASH_MASK
    jmp     .probe
.new:
    mov     byte [r8 + rax], 1
    mov     dword [r9 + rax*4], edi
    mov     dword [r10 + rax*4], 0
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
