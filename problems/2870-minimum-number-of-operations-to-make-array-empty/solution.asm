; LeetCode 2870. Minimum Number of Operations to Make Array Empty
; int minOperationsEmpty(int *nums, int numsSize)
; 相同数字必须一起删除，删除次数只取决于出现次数 c：
; c == 1 时无解；否则每次删 2 个或 3 个，最少次数为 ceil(c / 3)。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global minOperationsEmpty
minOperationsEmpty:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi                ; nums
    mov     r12d, esi               ; n

    cmp     r12d, 2
    jl      .run_init

    ; 堆排序，把相同数字聚到一起
    mov     r13d, r12d
    shr     r13d, 1
    dec     r13d
.build:
    mov     rdi, rbx
    mov     esi, r13d
    mov     edx, r12d
    call    msift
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
    call    msift
    dec     r13d
    jnz     .extract

.run_init:
    xor     r13d, r13d              ; 下标
    xor     r14d, r14d              ; 操作数

.run:
    cmp     r13d, r12d
    jge     .done
    mov     eax, dword [rbx + r13*4]
    mov     r15d, 1                 ; 当前数字出现次数
.count_run:
    inc     r13d
    cmp     r13d, r12d
    jge     .run_done
    cmp     dword [rbx + r13*4], eax
    jne     .run_done
    inc     r15d
    jmp     .count_run

.run_done:
    cmp     r15d, 1
    je      .fail
    mov     eax, r15d
    xor     edx, edx
    mov     ecx, 3
    div     ecx                     ; eax = c / 3, edx = c % 3
    add     r14d, eax
    test    edx, edx
    jz      .run
    inc     r14d                    ; 余数用一次 2 个操作处理
    jmp     .run

.done:
    mov     eax, r14d
    jmp     .epilogue
.fail:
    mov     eax, -1
.epilogue:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void msift(int *a, int root, int end)，end 为开区间。
msift:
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
    mov     r11d, dword [rdi + r9*4]
    cmp     r11d, r10d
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
