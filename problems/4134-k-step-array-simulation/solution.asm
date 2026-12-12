; LeetCode 4134. K-Step Array Simulation
; int *simulateArray(int *nums, int n, int k, int *returnSize)
;
; 每一轮同时更新：下标 i 若严格大于左邻就 +1，若不大于右邻就 -1，
; 判断都基于上一轮的数组。用两份缓冲区交替读写，最后拷到输出数组。
; 数据规模很小（n, k <= 100），O(n*k) 直接模拟。
;
; System V AMD64 ABI: rdi = nums, esi = n, edx = k, rcx = returnSize

default rel

%define MAXN 128

section .bss
align 4
buf1: resd MAXN
buf2: resd MAXN
out:  resd MAXN

section .text
global simulateArray
simulateArray:
    push    rbx
    push    r12
    push    r13
    push    r14

    mov     r12d, esi               ; n
    mov     r13d, edx               ; k
    mov     r14, rcx                ; returnSize

    ; 拷贝 nums 到 buf1
    lea     r8, [rel buf1]
    xor     eax, eax
.copy:
    cmp     eax, r12d
    jge     .copy_done
    movsxd  rcx, eax
    mov     edx, dword [rdi + rcx*4]
    mov     dword [r8 + rcx*4], edx
    inc     eax
    jmp     .copy
.copy_done:

    lea     r9, [rel buf2]
    xor     ebx, ebx                ; 轮次
.step:
    cmp     ebx, r13d
    jge     .step_done
    xor     eax, eax                ; i
.each:
    cmp     eax, r12d
    jge     .each_done
    movsxd  rcx, eax
    mov     r10d, dword [r8 + rcx*4]    ; v = cur[i]
    xor     r11d, r11d                  ; delta

    test    eax, eax
    jz      .right
    mov     esi, dword [r8 + rcx*4 - 4] ; cur[i-1]
    cmp     r10d, esi
    jle     .right
    inc     r11d                        ; 严格大于左邻则 +1
.right:
    lea     esi, [rax + 1]
    cmp     esi, r12d
    jge     .store
    movsxd  rsi, esi
    mov     esi, dword [r8 + rsi*4]     ; cur[i+1]
    cmp     r10d, esi
    jg      .store
    dec     r11d                        ; 不大于右邻则 -1
.store:
    add     r10d, r11d
    mov     dword [r9 + rcx*4], r10d
    inc     eax
    jmp     .each
.each_done:
    mov     rax, r8
    mov     r8, r9
    mov     r9, rax
    inc     ebx
    jmp     .step
.step_done:

    lea     r9, [rel out]
    xor     eax, eax
.out:
    cmp     eax, r12d
    jge     .out_done
    movsxd  rcx, eax
    mov     edx, dword [r8 + rcx*4]
    mov     dword [r9 + rcx*4], edx
    inc     eax
    jmp     .out
.out_done:
    mov     dword [r14], r12d
    lea     rax, [rel out]

    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
