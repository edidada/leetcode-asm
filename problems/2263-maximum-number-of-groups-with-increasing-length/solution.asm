; LeetCode 2263. Maximum Number of Groups With Increasing Length
; int maxIncreasingGroups(int *usageLimits, int usageLimitsSize)
; 排序后贪心累加可用次数。若能构造 1..g 组，需要至少 g*(g+1)/2 个元素。
;
; System V AMD64 ABI: rdi = usageLimits, esi = usageLimitsSize

default rel

section .text
; 快速排序：rdi = 数组, esi = lo, edx = hi
sort_int:
    cmp     esi, edx
    jge     .ret
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx

    ; 选择中间元素作为 pivot，并交换到末尾
    mov     eax, r13d
    add     eax, r14d
    shr     eax, 1
    mov     ecx, dword [r12 + rax*4]
    mov     edx, dword [r12 + r14*4]
    mov     dword [r12 + rax*4], edx
    mov     dword [r12 + r14*4], ecx
    mov     r15d, dword [r12 + r14*4]

    lea     ebx, [r13 - 1]          ; i = lo - 1
    mov     r10d, r13d              ; j = lo
.part_loop:
    cmp     r10d, r14d
    jge     .part_done
    mov     eax, dword [r12 + r10*4]
    cmp     eax, r15d
    jge     .part_next
    inc     ebx
    mov     ecx, dword [r12 + rbx*4]
    mov     dword [r12 + rbx*4], eax
    mov     dword [r12 + r10*4], ecx
.part_next:
    inc     r10d
    jmp     .part_loop
.part_done:
    inc     ebx
    mov     eax, dword [r12 + rbx*4]
    mov     ecx, dword [r12 + r14*4]
    mov     dword [r12 + rbx*4], ecx
    mov     dword [r12 + r14*4], eax

    mov     rdi, r12
    mov     esi, r13d
    lea     edx, [rbx - 1]
    call    sort_int
    mov     rdi, r12
    lea     esi, [rbx + 1]
    mov     edx, r14d
    call    sort_int

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
.ret:
    ret

global maxIncreasingGroups
maxIncreasingGroups:
    push    rbx
    push    r12
    push    r13
    mov     r12, rdi
    mov     r13d, esi

    mov     esi, 0
    lea     edx, [r13 - 1]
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
