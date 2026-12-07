; LeetCode 2860. Happy Students
; int countWays(int *nums, int numsSize)
; 排序后枚举选中的学生人数 k。若选中前 k 个，则需要
; nums[k-1] < k（被选中的都开心）且 nums[k] > k（未选中的都开心）。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global countWays
countWays:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi                ; nums
    mov     r12d, esi               ; n

    cmp     r12d, 2
    jl      .check

    ; 堆排序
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

.check:
    xor     r13d, r13d              ; k = 选中的学生人数
    xor     r14d, r14d              ; 答案
.loop:
    cmp     r13d, r12d
    jg      .done

    test    r13d, r13d
    jz      .left_ok
    mov     eax, dword [rbx + r13*4 - 4]
    cmp     eax, r13d
    jge     .next                   ; 最大被选中者不满足 < k
.left_ok:
    cmp     r13d, r12d
    jge     .count
    mov     eax, dword [rbx + r13*4]
    cmp     eax, r13d
    jle     .next                   ; 最小未选中者不满足 > k
.count:
    inc     r14d
.next:
    inc     r13d
    jmp     .loop

.done:
    mov     eax, r14d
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
