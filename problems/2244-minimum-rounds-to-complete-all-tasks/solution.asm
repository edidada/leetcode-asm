; LeetCode 2244. Minimum Rounds to Complete All Tasks
; int minimumRounds(int *tasks, int tasksSize)
; 同一难度只能整批完成，所以先统计每种难度的任务数。数量为 1 时无解；
; 否则每轮 2 或 3 个，最少轮数为 ceil(count / 3) = (count + 2) / 3。
;
; System V AMD64 ABI: rdi = tasks, esi = tasksSize

default rel

section .bss
align 4
mr_copy: resd 100000

section .text
global minimumRounds
minimumRounds:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    lea     rbx, [rel mr_copy]
    mov     r12d, esi
    xor     ecx, ecx
.copy:
    cmp     ecx, r12d
    jge     .copied
    mov     eax, dword [rdi + rcx*4]
    mov     dword [rbx + rcx*4], eax
    inc     ecx
    jmp     .copy

.copied:
    mov     rdi, rbx
    mov     esi, r12d
    call    hsort

    xor     r15d, r15d              ; 答案
    xor     r13d, r13d              ; i
.outer:
    cmp     r13d, r12d
    jge     .done
    mov     r14d, r13d
    inc     r14d                    ; j
.run:
    cmp     r14d, r12d
    jge     .run_done
    mov     ecx, dword [rbx + r13*4]
    cmp     dword [rbx + r14*4], ecx
    jne     .run_done
    inc     r14d
    jmp     .run
.run_done:
    mov     ecx, r14d
    sub     ecx, r13d               ; 这一组数量
    cmp     ecx, 1
    je      .impossible
    lea     eax, [rcx + 2]
    xor     edx, edx
    mov     r8d, 3
    div     r8d
    add     r15d, eax
    mov     r13d, r14d
    jmp     .outer

.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.impossible:
    mov     eax, -1
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void hsort(int *a, int n)：原地堆排序（升序）
hsort:
    cmp     esi, 2
    jl      .ret

    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12d, esi

    mov     r13d, esi
    shr     r13d, 1
    dec     r13d
.build:
    mov     rdi, rbx
    mov     esi, r13d
    mov     edx, r12d
    call    sift
    dec     r13d
    jns     .build

    mov     r13d, r12d
    dec     r13d
.extract:
    mov     eax, dword [rbx]
    mov     ecx, dword [rbx + r13*4]
    mov     dword [rbx], ecx
    mov     dword [rbx + r13*4], eax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    sift
    dec     r13d
    jnz     .extract

    pop     r13
    pop     r12
    pop     rbx
.ret:
    ret

; void sift(int *a, int start, int end)：大顶堆下沉，end 为开区间
sift:
    mov     eax, esi
    mov     r8d, dword [rdi + rax*4]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10d, dword [rdi + rcx*4]
    cmp     dword [rdi + r9*4], r10d
    jle     .no_right
    mov     ecx, r9d
.no_right:
    mov     r9d, dword [rdi + rcx*4]
    cmp     r8d, r9d
    jge     .place
    mov     dword [rdi + rax*4], r9d
    mov     eax, ecx
    jmp     .loop
.place:
    mov     dword [rdi + rax*4], r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
