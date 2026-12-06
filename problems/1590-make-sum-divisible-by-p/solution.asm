; LeetCode 1590. Make Sum Divisible by P
; int minSubarray(int *nums, int numsSize, int p)
; 记 total % p = rem。需要删除一个和模 p 等于 rem 的最短子数组。
; 用前缀和模 p，配合开放寻址哈希表记录每个余数最后出现的位置。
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
    mov     r15d, TABLE_SIZE - 1    ; mask

    xor     eax, eax
    mov     rdi, r13
    mov     ecx, TABLE_SIZE
    rep stosd
    mov     rdi, r14
    mov     ecx, TABLE_SIZE
    rep stosd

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
    xor     edx, edx
    div     r12
    test    edx, edx
    jne     .nonzero
    xor     eax, eax
    jmp     .epilogue

.nonzero:
    mov     r9d, edx                ; rem

    ; 前缀 0 出现在下标 -1，key = 0 + 1 = 1
    mov     dword [r13 + 4], 1
    mov     dword [r14 + 4], -1

    xor     r8d, r8d                ; prefix
    xor     ebx, ebx                ; i
    mov     dword [rsp], 0x7FFFFFFF ; best

.loop:
    cmp     ebx, r11d
    jge     .finish

    mov     eax, r8d
    movsxd  rdx, dword [r10 + rbx*4]
    add     rax, rdx
    xor     edx, edx
    div     r12
    mov     r8d, edx                ; prefix = (prefix + nums[i]) % p

    ; target = (prefix - rem + p) % p
    mov     eax, r8d
    sub     eax, r9d
    jns     .target_ok
    add     eax, r12d
.target_ok:
    lea     edx, [rax + 1]          ; stored key = target + 1
    mov     eax, edx
    and     eax, r15d

.probe:
    mov     ecx, dword [r13 + rax*4]
    test    ecx, ecx
    je      .insert_current
    cmp     ecx, edx
    je      .found
    inc     eax
    and     eax, r15d
    jmp     .probe

.found:
    mov     ecx, dword [r14 + rax*4]
    mov     esi, ebx
    sub     esi, ecx                ; length = i - j
    cmp     esi, dword [rsp]
    jge     .insert_current
    mov     dword [rsp], esi

.insert_current:
    ; 把当前前缀 prefix 插入/更新到表中
    lea     edx, [r8 + 1]
    mov     eax, edx
    and     eax, r15d
.probe_insert:
    mov     ecx, dword [r13 + rax*4]
    test    ecx, ecx
    je      .insert_slot
    cmp     ecx, edx
    je      .update_slot
    inc     eax
    and     eax, r15d
    jmp     .probe_insert

.insert_slot:
    mov     dword [r13 + rax*4], edx
.update_slot:
    mov     dword [r14 + rax*4], ebx

.next:
    inc     ebx
    jmp     .loop

.finish:
    mov     eax, dword [rsp]
    cmp     eax, r11d
    jl      .epilogue
    mov     eax, -1

.epilogue:
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
