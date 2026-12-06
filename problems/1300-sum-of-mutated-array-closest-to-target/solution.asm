; LeetCode 1300. Sum of Mutated Array Closest to Target
; int findBestValue(int *arr, int arrSize, int target)
; 对候选值 value 二分查找：sum(min(arr[i], value)) 随 value 单调不减。
; 找到最小的使和 >= target 的 value，再与 value-1 比较绝对差，取更优者。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, edx = target

default rel

section .text
global findBestValue
findBestValue:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     rbx, rdi                ; arr
    mov     r12d, esi               ; arrSize
    mov     r13d, edx               ; target

    xor     r15d, r15d              ; 最大值
    xor     ecx, ecx
.max_loop:
    cmp     ecx, r12d
    jge     .max_done
    mov     eax, dword [rbx + rcx*4]
    cmp     eax, r15d
    jle     .max_next
    mov     r15d, eax
.max_next:
    inc     ecx
    jmp     .max_loop

.max_done:
    xor     r14d, r14d              ; lo = 0, hi = r15d

.bs:
    cmp     r14d, r15d
    jge     .bs_done
    mov     eax, r14d
    add     eax, r15d
    shr     eax, 1                  ; mid
    mov     dword [rsp], eax

    mov     rdi, rbx
    mov     esi, r12d
    mov     edx, eax
    call    sum_capped
    cmp     rax, r13
    jl      .go_up
    mov     r15d, dword [rsp]       ; hi = mid
    jmp     .bs

.go_up:
    mov     r14d, dword [rsp]       ; lo = mid + 1
    inc     r14d
    jmp     .bs

.bs_done:
    ; 候选 value = r14d
    mov     rdi, rbx
    mov     esi, r12d
    mov     edx, r14d
    call    sum_capped
    mov     rcx, rax
    sub     rcx, r13
    jns     .abs1
    neg     rcx
.abs1:
    mov     qword [rsp], rcx        ; 当前最优差值
    mov     r15d, r14d              ; 当前最优 value

    test    r14d, r14d
    jz      .finish
    mov     edx, r14d
    dec     edx
    mov     rdi, rbx
    mov     esi, r12d
    call    sum_capped
    mov     rcx, rax
    sub     rcx, r13
    jns     .abs2
    neg     rcx
.abs2:
    cmp     rcx, qword [rsp]
    jg      .finish
    mov     qword [rsp], rcx
    mov     r15d, r14d
    dec     r15d

.finish:
    mov     eax, r15d
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; long long sum_capped(int *arr, int n, int cap)
; rdi = arr, esi = n, edx = cap, 返回值 rax
sum_capped:
    xor     eax, eax
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx*4]
    cmp     r8d, edx
    jle     .add
    mov     r8d, edx
.add:
    add     rax, r8
    inc     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
