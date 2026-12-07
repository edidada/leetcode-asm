; LeetCode 2410. Maximum Matching of Players With Trainers
; int matchPlayersAndTrainers(int *players, int playersSize,
;                             int *trainers, int trainersSize)
; 两队分别排序，然后双指针从小到大贪心匹配。
;
; System V AMD64 ABI: rdi = players, esi = playersSize, rdx = trainers,
;                    ecx = trainersSize, 返回值 eax

default rel

section .text
; rdi = a, esi = root, edx = heapSize，将 a[root] 下沉
mp_sift:
    lea     eax, [rsi * 2 + 1]      ; child
    mov     r8d, dword [rdi + rsi * 4]
.sloop:
    cmp     eax, edx
    jge     .done
    lea     ecx, [rax + 1]
    cmp     ecx, edx
    jge     .have_child
    mov     r9d, dword [rdi + rax * 4]
    mov     r10d, dword [rdi + rcx * 4]
    cmp     r10d, r9d
    jle     .have_child
    mov     eax, ecx                ; 选择较大的孩子
.have_child:
    mov     r9d, dword [rdi + rax * 4]
    cmp     r9d, r8d
    jle     .done
    mov     dword [rdi + rsi * 4], r9d
    mov     esi, eax
    lea     eax, [rax * 2 + 1]
    jmp     .sloop
.done:
    mov     dword [rdi + rsi * 4], r8d
    ret

; rdi = a, esi = n，原地升序排序（堆排序）
mp_sort:
    push    rbx
    push    rbp
    push    r12
    push    r13
    sub     rsp, 8
    mov     rbx, rdi
    mov     ebp, esi

    ; 建大顶堆
    mov     r12d, ebp
    sar     r12d, 1
    dec     r12d
.build:
    cmp     r12d, 0
    jl      .sort_setup
    mov     rdi, rbx
    mov     esi, r12d
    mov     edx, ebp
    call    mp_sift
    dec     r12d
    jmp     .build

.sort_setup:
    mov     r13d, ebp
    dec     r13d
.extract:
    cmp     r13d, 0
    jle     .done
    mov     eax, dword [rbx]
    mov     ecx, dword [rbx + r13 * 4]
    mov     dword [rbx], ecx
    mov     dword [rbx + r13 * 4], eax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    mp_sift
    dec     r13d
    jmp     .extract

.done:
    add     rsp, 8
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

global matchPlayersAndTrainers
matchPlayersAndTrainers:
    push    rbx
    push    rbp
    push    r12
    push    r13
    sub     rsp, 8
    mov     rbx, rdi
    mov     ebp, esi
    mov     r12, rdx
    mov     r13d, ecx

    mov     rdi, rbx
    mov     esi, ebp
    call    mp_sort
    mov     rdi, r12
    mov     esi, r13d
    call    mp_sort

    xor     eax, eax                ; 匹配数
    xor     ecx, ecx                ; 玩家指针
    xor     edx, edx                ; 教练指针
.loop:
    cmp     ecx, ebp
    jge     .done
    cmp     edx, r13d
    jge     .done
    mov     r8d, dword [rbx + rcx * 4]
    mov     r9d, dword [r12 + rdx * 4]
    cmp     r9d, r8d
    jl      .advance_trainer
    inc     eax
    inc     ecx
    inc     edx
    jmp     .loop
.advance_trainer:
    inc     edx
    jmp     .loop

.done:
    add     rsp, 8
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
