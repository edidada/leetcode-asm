; LeetCode 1343. Number of Sub-arrays of Size K and Average Greater than or Equal to Threshold
; int numOfSubarrays(int *arr, int arrSize, int k, int threshold)
; 滑动窗口维护长度为 k 的区间和，与 k*threshold 比较（避免除法误差）。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, edx = k, ecx = threshold

default rel

section .text
global numOfSubarrays
numOfSubarrays:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; arr
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k
    mov     r15d, ecx               ; threshold

    movsxd  rax, r14d
    movsxd  rdx, r15d
    imul    rax, rdx                ; 目标：k * threshold
    mov     rbx, rax

    xor     r9, r9                  ; 窗口和
    xor     r8d, r8d                ; i
    xor     eax, eax                ; 计数
.loop:
    cmp     r8d, r13d
    jge     .done
    movsxd  rdx, r8d
    movsxd  rcx, dword [r12 + rdx*4]
    add     r9, rcx
    mov     ecx, r8d
    sub     ecx, r14d
    jl      .noremove
    movsxd  rdx, ecx
    movsxd  rcx, dword [r12 + rdx*4]
    sub     r9, rcx
.noremove:
    mov     ecx, r8d
    sub     ecx, r14d
    inc     ecx                     ; 窗口起点下标
    js      .next                   ; 窗口还没填满
    cmp     r9, rbx
    jl      .next
    inc     eax
.next:
    inc     r8d
    jmp     .loop
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits