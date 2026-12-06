; LeetCode 1590. Make Sum Divisible by P
; int minSubarray(int *nums, int numsSize, int p)
; 记 total % p = rem。需要删除一个和模 p 等于 rem 的最短子数组。
; 用前缀和模 p，配合开放寻址哈希表记录每个余数最后出现的位置。
; 表用 key+1 存储，0 表示空槽。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = p, 返回值 eax

default rel

%define TABLE_SIZE 262144

section .bss
align 4
subarray_keys:
    resd TABLE_SIZE
subarray_vals:
    resd TABLE_SIZE

section .text
global minSubarray
minSubarray:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r10, rdi                ; nums
    mov     r11d, esi               ; numsSize
    mov     r12d, edx               ; p
    lea     r13, [rel subarray_keys]
    lea     r14, [rel subarray_vals]
    mov     r15d, TABLE_SIZE - 1    ; 哈希掩码

    ; 清空哈希表
    xor     eax, eax
    mov     rdi, r13
    mov     ecx, TABLE_SIZE
    rep stosd
    mov     rdi, r14
    mov     ecx, TABLE_SIZE
    rep stosd

    ; 计算 total % p
    xor     rax, rax
    xor     ecx, ecx
.total_loop:
    cmp     ecx, r11d
    jge     .total_done
    movsxd  rdx, dword [r10 + rcx*4]
    add     rax, rdx
    inc     ecx
    jmp     .total_loop

.total_done:
    cqo
    idiv    r12
    test    edx, edx
    jne     .nonzero
    xor     eax, eax                ; 已经是 p 的倍数
    jmp     .epilogue

.nonzero:
    mov     r9d, edx                ; rem = total % p

    ; 前缀 0 出现在下标 -1
    mov     dword [r13], 1          ; key 0 -> 存 1
    mov     dword [r14], -1

    xor     r8d, r8d                ; prefix = 0
    xor     ebx, ebx                ; i = 0
    mov     dword [rsp], 1000000000 ; best = INF

.loop:
    cmp     ebx, r11d
    jge     .finish

    ; prefix = (prefix + nums[i]) % p
    mov     eax, r8d
    movsxd  rdx, dword [r10 + rbx*4]
    add     rax, rdx
    xor     edx, edx
    div     r12
    mov     r8d, edx

    ; target = (prefix - rem + p) % p
    mov     eax, r8d
    sub     eax, r9d
    jns     .target_ok
    add     eax, r12d
.target_ok:
    inc     eax                     ; 存储的 key = target + 1
    mov     edx, eax
    and     eax, r15d               ; 哈希槽

.probe:
    mov     ecx, dword [r13 + rax*4]
    test    ecx, ecx
    je      .insert
    cmp     ecx, edx
    je      .found
    inc     eax
    and     eax, r15d
    jmp     .probe

.found:
    mov     ecx, dword [r14 + rax*4] ; 上次出现的位置 j
    mov     esi, ebx
    sub     esi, ecx                 ; 删除长度 = i - j
    cmp     esi, dword [rsp]
    jge     .update
    mov     dword [rsp], esi
.update:
    mov     dword [r14 + rax*4], ebx
    jmp     .next

.insert:
    mov     dword [r13 + rax*4], edx
    mov     dword [r14 + rax*4], ebx

.next:
    inc     ebx
    jmp     .loop

.finish:
    mov     eax, dword [rsp]
    cmp     eax, r11d
    jl      .epilogue
    mov     eax, -1                 ; 不能删除整个数组

.epilogue:
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
