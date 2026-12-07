; LeetCode 2530. Maximal Score After Applying K Operations
; long long maxKelements(int *nums, int numsSize, int k)
; 原地维护大顶堆：每次取堆顶加入得分，并把堆顶替换为 ceil(x / 3)，
; 然后重新下沉。重复 k 次。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 rax

default rel

section .text
global maxKelements
maxKelements:
    mov     edx, edx                ; k 零扩展
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12, rdi                ; 堆数组
    mov     r13d, esi               ; 堆大小
    mov     r14d, edx               ; 操作次数

    mov     ebx, r13d
    sar     ebx, 1
    dec     ebx                     ; i = n / 2 - 1
.build:
    cmp     ebx, 0
    jl      .built
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, ebx
    call    mx_sift
    dec     ebx
    jmp     .build
.built:
    xor     ebp, ebp                ; score = 0
.op:
    test    r14d, r14d
    jle     .done
    mov     eax, dword [r12]        ; 当前最大值
    mov     ecx, eax                ; 零扩展到 64 位
    add     rbp, rcx                ; score += max
    add     eax, 2
    xor     edx, edx
    mov     ecx, 3
    div     ecx                     ; eax = ceil(old / 3)
    mov     dword [r12], eax
    mov     rdi, r12
    mov     esi, r13d
    xor     edx, edx
    call    mx_sift
    dec     r14d
    jmp     .op
.done:
    mov     rax, rbp
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; mx_sift(int *heap, int n, int i) —— 大顶堆下沉
mx_sift:
    mov     esi, esi                ; n 零扩展
    mov     edx, edx                ; i 零扩展
.outer:
    mov     eax, edx
    add     eax, eax
    inc     eax                     ; left = 2i + 1
    cmp     eax, esi
    jge     .done
    mov     r8d, eax                ; largest = left
    lea     r9d, [rax + 1]          ; right
    cmp     r9d, esi
    jge     .cmp
    mov     r10d, dword [rdi + r9*4]
    mov     r11d, dword [rdi + rax*4]
    cmp     r10d, r11d
    jle     .cmp
    mov     r8d, r9d
.cmp:
    mov     r10d, dword [rdi + rdx*4]
    mov     r11d, dword [rdi + r8*4]
    cmp     r11d, r10d
    jle     .done
    mov     dword [rdi + rdx*4], r11d
    mov     dword [rdi + r8*4], r10d
    mov     edx, r8d
    jmp     .outer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
