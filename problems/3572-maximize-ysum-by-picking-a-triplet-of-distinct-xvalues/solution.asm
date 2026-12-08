; LeetCode 3572. Maximize Y-Sum by Picking a Triplet of Distinct X-Values
; int maxSumDistinctTriplet(int *x, int xSize, int *y, int ySize)
; 只需维护当前 y 值最大的三个不同 x。遍历每个 (x[i], y[i])：
;   - 若 x[i] 已在三个候选里，用更大的 y 更新；
;   - 否则若不足三个就加入，否则替换掉 y 最小的候选。
; 最终三个候选的 y 之和即为答案；不足三个不同 x 时返回 -1。
;
; System V AMD64 ABI: rdi = x, esi = xSize, rdx = y, ecx = ySize

default rel

section .text
global maxSumDistinctTriplet
maxSumDistinctTriplet:
    push    rbx
    sub     rsp, 48
    ; [rsp+0..8]   : 三个 x
    ; [rsp+16..32] : 三个 y（64 位）

    mov     rsi, rdx                ; y 指针
    mov     edx, ecx                ; 长度
    xor     r8d, r8d                ; 候选数量
    xor     r9d, r9d                ; i

.loop:
    cmp     r9d, edx
    jge     .done
    mov     r10d, dword [rdi + r9*4] ; x[i]
    movsxd  r11, dword [rsi + r9*4]  ; y[i]

    xor     ecx, ecx
.search:
    cmp     ecx, r8d
    jge     .not_found
    cmp     dword [rsp + rcx*4], r10d
    je      .found
    inc     ecx
    jmp     .search

.found:
    cmp     r11, qword [rsp + 16 + rcx*8]
    jle     .next
    mov     qword [rsp + 16 + rcx*8], r11
    jmp     .next

.not_found:
    cmp     r8d, 3
    jge     .full
    mov     dword [rsp + r8*4], r10d
    mov     qword [rsp + 16 + r8*8], r11
    inc     r8d
    jmp     .next

.full:
    xor     ecx, ecx                ; j
    xor     ebx, ebx                ; 最小值的下标
    mov     rax, qword [rsp + 16]
.min_loop:
    inc     ecx
    cmp     ecx, 3
    jge     .min_done
    cmp     rax, qword [rsp + 16 + rcx*8]
    jle     .min_loop
    mov     rax, qword [rsp + 16 + rcx*8]
    mov     ebx, ecx
    jmp     .min_loop
.min_done:
    cmp     r11, rax
    jle     .next
    mov     dword [rsp + rbx*4], r10d
    mov     qword [rsp + 16 + rbx*8], r11

.next:
    inc     r9d
    jmp     .loop

.done:
    cmp     r8d, 3
    jl      .impossible
    mov     rax, qword [rsp + 16]
    add     rax, qword [rsp + 24]
    add     rax, qword [rsp + 32]
    jmp     .ret
.impossible:
    mov     eax, -1
.ret:
    add     rsp, 48
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
