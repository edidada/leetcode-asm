; LeetCode 2453. Destroy Sequential Targets
; int destroyTargets(int *nums, int numsSize, int space)
; 按 nums[i] % space 分组，取元素最多的组，返回该组中最小的元素。
; 余数范围可能很大，使用开放寻址哈希表统计。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = space, 返回值 eax

default rel

%define TABLE_SIZE 262144
%define TABLE_MASK 262143

section .bss
align 8
dt_keys:
    resq TABLE_SIZE
dt_count:
    resd TABLE_SIZE
dt_min:
    resd TABLE_SIZE

section .text
global destroyTargets
destroyTargets:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r14d, esi               ; numsSize
    mov     r15d, edx               ; space
    lea     r8, [rel dt_keys]
    lea     r9, [rel dt_count]
    lea     r10, [rel dt_min]
    mov     r11d, TABLE_MASK

    lea     rdi, [rel dt_keys]
    xor     eax, eax
    mov     ecx, TABLE_SIZE
    rep stosq
    lea     rdi, [rel dt_count]
    mov     ecx, TABLE_SIZE
    rep stosd

    xor     r13d, r13d              ; 下标
.build:
    cmp     r13d, r14d
    jge     .scan_setup

    mov     ebp, dword [r12 + r13 * 4]  ; 当前值
    mov     eax, ebp
    xor     edx, edx
    mov     ecx, r15d
    div     ecx                     ; edx = value % space

    inc     edx                     ; key = remainder + 1，0 表示空槽
    mov     rbx, rdx
    mov     rax, rbx
    mov     rcx, 0x9E3779B1
    imul    rax, rcx
    and     rax, r11                ; 哈希到表内
.probe:
    mov     rcx, qword [r8 + rax * 8]
    test    rcx, rcx
    jz      .empty
    cmp     rcx, rbx
    je      .found
    inc     rax
    and     rax, r11
    jmp     .probe

.empty:
    mov     qword [r8 + rax * 8], rbx
    mov     dword [r9 + rax * 4], 1
    mov     dword [r10 + rax * 4], ebp
    jmp     .next
.found:
    inc     dword [r9 + rax * 4]
    mov     ecx, dword [r10 + rax * 4]
    cmp     ebp, ecx
    jge     .next
    mov     dword [r10 + rax * 4], ebp
.next:
    inc     r13d
    jmp     .build

.scan_setup:
    xor     ebp, ebp                ; 最大组大小
    mov     r13d, 0x7fffffff        ; 最大组中的最小值
    xor     ecx, ecx
.scan:
    cmp     ecx, TABLE_SIZE
    jge     .done
    mov     eax, dword [r9 + rcx * 4]
    test    eax, eax
    jz      .scan_next
    cmp     eax, ebp
    jl      .scan_next
    jg      .new_best
    mov     edx, dword [r10 + rcx * 4]
    cmp     edx, r13d
    jge     .scan_next
    mov     r13d, edx
    jmp     .scan_next
.new_best:
    mov     ebp, eax
    mov     r13d, dword [r10 + rcx * 4]
.scan_next:
    inc     ecx
    jmp     .scan

.done:
    mov     eax, r13d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
