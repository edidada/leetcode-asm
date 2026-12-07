; LeetCode 2594. Minimum Time to Repair Cars
; long long repairCars(int *ranks, int ranksSize, int cars)
; 二分答案时间 T：机械师 rank 在 T 时间内能修 floor(sqrt(T / rank)) 辆车。
; 若所有机械师修车数之和 >= cars，则 T 可行。上界取 minRank * cars^2。
;
; System V AMD64 ABI: rdi = ranks, esi = ranksSize, edx = cars, 返回值 rax

default rel

section .text
global repairCars
repairCars:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx               ; cars

    mov     ebx, dword [r12]        ; 最小 rank
    mov     ecx, 1
.min_loop:
    cmp     ecx, r13d
    jge     .min_done
    mov     eax, dword [r12 + rcx*4]
    cmp     eax, ebx
    jge     .min_next
    mov     ebx, eax
.min_next:
    inc     ecx
    jmp     .min_loop
.min_done:
    movsxd  rax, ebx
    movsxd  rcx, r14d
    imul    rax, rcx
    imul    rax, rcx                ; hi = minRank * cars * cars
    mov     rbp, rax
    xor     r15, r15                ; lo = 0
.bs:
    cmp     r15, rbp
    jge     .done
    mov     rbx, r15
    add     rbx, rbp
    shr     rbx, 1                  ; mid
    mov     rdi, r12
    mov     esi, r13d
    mov     rdx, rbx
    mov     ecx, r14d
    call    rc_count
    movsxd  rdx, r14d
    cmp     rax, rdx
    jge     .feasible
    lea     r15, [rbx + 1]
    jmp     .bs
.feasible:
    mov     rbp, rbx
    jmp     .bs
.done:
    mov     rax, r15
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; rc_count(int *ranks, int n, long long t, long long limit)
; 返回在时间 t 内所有机械师能修的车辆总数（达到 limit 后提前停止）
rc_count:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx                ; t
    mov     rbp, rcx                ; limit
    xor     ebx, ebx                ; 总数
    xor     r15d, r15d              ; 下标
.loop:
    cmp     r15d, r13d
    jge     .done
    mov     r8d, dword [r12 + r15*4]
    mov     rax, r14
    xor     edx, edx
    div     r8                      ; t / rank
    mov     rdi, rax
    call    isqrt64                 ; floor(sqrt(t / rank))
    add     rbx, rax
    cmp     rbx, rbp
    jge     .done
    inc     r15d
    jmp     .loop
.done:
    mov     rax, rbx
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; isqrt64(long long v) —— 整数二分求 floor(sqrt(v))，v <= 1e14
isqrt64:
    xor     eax, eax                ; lo
    mov     ecx, 10000000           ; hi
.loop:
    cmp     rax, rcx
    jge     .done
    lea     r8, [rax + rcx + 1]
    shr     r8, 1                   ; mid
    mov     r9, r8
    imul    r9, r9
    cmp     r9, rdi
    jbe     .go
    lea     rcx, [r8 - 1]
    jmp     .loop
.go:
    mov     rax, r8
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
