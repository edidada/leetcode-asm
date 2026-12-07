; LeetCode 2261. K Divisible Elements Subarrays
; int countDistinct(int *nums, int numsSize, int k, int p)
; 枚举所有子数组，用前缀和判断其中能被 p 整除的元素个数，并把子数组哈希后放入集合。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, ecx = p

default rel

section .bss
align 8
cd_table: resq 262144           ; 131072 个 16 字节槽位
align 4
cd_pref: resd 205

section .text
global countDistinct
countDistinct:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    mov     r15d, ecx

    lea     rdi, [rel cd_table]
    xor     eax, eax
    mov     ecx, 262144
    rep stosq

    lea     r11, [rel cd_pref]
    mov     dword [r11], 0
    xor     ecx, ecx                ; divisible count
    xor     r8d, r8d
.pref_loop:
    cmp     r8d, r13d
    jge     .pref_done
    mov     eax, dword [r12 + r8*4]
    cdq
    idiv    r15d
    test    edx, edx
    jne     .not_div
    inc     ecx
.not_div:
    mov     dword [r11 + r8*4 + 4], ecx
    inc     r8d
    jmp     .pref_loop
.pref_done:
    lea     r10, [rel cd_table]
    xor     ebx, ebx                ; distinct count
    xor     ebp, ebp                ; start
.start_loop:
    cmp     ebp, r13d
    jge     .done
    xor     r9, r9                  ; hash of nums[start..end]
    mov     r8d, ebp                ; end
.end_loop:
    cmp     r8d, r13d
    jge     .next_start

    lea     r11, [rel cd_pref]
    mov     eax, dword [r11 + r8*4 + 4]
    sub     eax, dword [r11 + rbp*4]
    cmp     eax, r14d
    jg      .skip

    mov     eax, dword [r12 + r8*4]
    imul    r9, r9, 1000003
    add     r9, rax

    mov     edx, r8d
    sub     edx, ebp
    inc     edx                     ; length

    mov     rax, r9
    and     eax, 131071
.probe:
    mov     rcx, rax
    shl     rcx, 4
    add     rcx, r10
    mov     esi, dword [rcx + 12]
    test    esi, esi
    jz      .insert
    cmp     qword [rcx], r9
    jne     .advance
    cmp     esi, edx
    jne     .advance

    ; 哈希和长度都相同时，逐元素确认是否为同一个子数组
    xor     r11d, r11d
.compare:
    cmp     r11d, edx
    jge     .skip
    lea     esi, [rbp + r11]
    mov     esi, dword [r12 + rsi*4]
    mov     edi, dword [rcx + 8]
    add     edi, r11d
    cmp     esi, dword [r12 + rdi*4]
    jne     .advance
    inc     r11d
    jmp     .compare

.advance:
    inc     eax
    and     eax, 131071
    jmp     .probe
.insert:
    mov     qword [rcx], r9
    mov     dword [rcx + 8], ebp
    mov     dword [rcx + 12], edx
    inc     ebx

.skip:
    inc     r8d
    jmp     .end_loop
.next_start:
    inc     ebp
    jmp     .start_loop
.done:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
