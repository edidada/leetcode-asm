; LeetCode 2364. Count Number of Bad Pairs
; long long countBadPairs(int *nums, int numsSize)
; 好数对满足 nums[j] - nums[i] == j - i，即 nums[i] - i 相同。
; 用开放寻址哈希表统计每个 nums[i] - i 之前出现的次数，
; 好数对数量累加该次数，坏数对 = 总对数 - 好数对。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

default rel

section .bss
align 8
cbp_keys:
    resq 262144
align 4
cbp_cnt:
    resd 262144

section .text
global countBadPairs
countBadPairs:
    push    rbx
    mov     rbx, rdi
    lea     rdi, [rel cbp_keys]
    xor     eax, eax
    mov     ecx, 262144
    rep stosq
    lea     rdi, [rel cbp_cnt]
    mov     ecx, 262144
    rep stosd
    mov     rdi, rbx
    lea     r10, [rel cbp_keys]
    lea     r11, [rel cbp_cnt]
    xor     r9d, r9d                ; good pairs count
    xor     ecx, ecx                ; index
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  r8, dword [rdi + rcx*4]
    sub     r8, rcx                 ; key = nums[i] - i
    mov     rax, r8
    mov     rdx, 0x9E3779B97F4A7C15
    imul    rax, rdx
    shr     rax, 40
    and     eax, 262143
.probe:
    mov     edx, [r11 + rax*4]
    test    edx, edx
    jz      .empty
    cmp     qword [r10 + rax*8], r8
    je      .found
    inc     eax
    and     eax, 262143
    jmp     .probe
.found:
    add     r9, rdx                 ; good += previous occurrences
    inc     dword [r11 + rax*4]
    jmp     .next
.empty:
    mov     [r10 + rax*8], r8
    mov     dword [r11 + rax*4], 1
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, esi
    mov     edx, esi
    dec     edx
    imul    rax, rdx                ; n * (n - 1)
    shr     rax, 1
    sub     rax, r9                 ; total pairs - good pairs
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
