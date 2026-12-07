; LeetCode 2263. Maximum Number of Groups With Increasing Length
; int maxIncreasingGroups(int *usageLimits, int usageLimitsSize)
; 排序后贪心累加可用次数。若能构造 1..g 组，需要至少 g*(g+1)/2 个元素。
;
; System V AMD64 ABI: rdi = usageLimits, esi = usageLimitsSize

default rel

section .text
; 堆下沉：rdi = 数组, esi = 堆大小, edx = 根下标
sift_down_max:
.loop:
    mov     eax, edx
    lea     ecx, [rax*2 + 1]        ; left child
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx*4]
    lea     r9d, [rcx + 1]
    cmp     r9d, esi
    jge     .child_ready
    mov     r10d, dword [rdi + r9*4]
    cmp     r10d, r8d
    jle     .child_ready
    mov     r8d, r10d
    mov     ecx, r9d
.child_ready:
    cmp     r8d, dword [rdi + rdx*4]
    jle     .done
    mov     r10d, dword [rdi + rdx*4]
    mov     dword [rdi + rdx*4], r8d
    mov     dword [rdi + rcx*4], r10d
    mov     edx, ecx
    jmp     .loop
.done:
    ret

; 堆排序：rdi = 数组, esi = 长度
sort_int:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi

    ; 建最大堆
    mov     r14d, r13d
    shr     r14d, 1
    dec     r14d
.build:
    cmp     r14d, 0
    jl      .build_done
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, r14d
    call    sift_down_max
    dec     r14d
    jmp     .build
.build_done:
    mov     r15d, r13d
    dec     r15d                    ; end
.sort_loop:
    cmp     r15d, 0
    jle     .done
    mov     eax, dword [r12]
    mov     ecx, dword [r12 + r15*4]
    mov     dword [r12], ecx
    mov     dword [r12 + r15*4], eax

    mov     rdi, r12
    mov     esi, r15d
    xor     edx, edx
    call    sift_down_max
    dec     r15d
    jmp     .sort_loop

.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global maxIncreasingGroups
maxIncreasingGroups:
    push    rbx
    push    r12
    push    r13
    mov     r12, rdi
    mov     r13d, esi

    mov     rdi, r12
    mov     esi, r13d
    call    sort_int

    xor     ebx, ebx                ; groups
    xor     r8, r8                  ; total usage
    xor     ecx, ecx
.loop:
    cmp     ecx, r13d
    jge     .done
    movsxd  rax, dword [r12 + rcx*4]
    add     r8, rax

    lea     rdx, [rbx + 1]
    lea     r9, [rdx + 1]
    imul    rdx, r9
    shr     rdx, 1                  ; (groups+1)*(groups+2)/2
    cmp     r8, rdx
    jl      .next
    inc     ebx
.next:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, ebx
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
