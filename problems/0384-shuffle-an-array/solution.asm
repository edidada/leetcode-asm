; 384. Shuffle an Array
; 结构体：{ int *orig; int *cur; int n; unsigned state; } —— orig 0、cur 8、n 16、state 20
; reset 拷贝 orig 到 cur；shuffle 用 xorshift32 产生随机数，做 Fisher-Yates 洗牌。
section .text
global shuffleCreate
global shuffleReset
global shuffleShuffle

extern malloc
extern memcpy

; Solution *solutionCreate(int *nums, int numsSize)
shuffleCreate:
    push rbx
    push r12
    push r13
    mov r12, rdi                 ; nums
    mov r13d, esi                ; n
    mov edi, 24
    call malloc wrt ..plt
    mov rbx, rax
    mov [rbx + 16], r13d         ; n
    mov dword [rbx + 20], 0x12345678  ; state 种子
    mov edi, r13d
    shl edi, 2
    call malloc wrt ..plt
    mov [rbx], rax
    mov edi, r13d
    shl edi, 2
    call malloc wrt ..plt
    mov [rbx + 8], rax
    ; 复制 nums 到 orig 和 cur
    mov rdi, [rbx]
    mov rsi, r12
    mov edx, r13d
    shl edx, 2
    call memcpy wrt ..plt
    mov rdi, [rbx + 8]
    mov rsi, r12
    mov edx, r13d
    shl edx, 2
    call memcpy wrt ..plt
    mov rax, rbx
    pop r13
    pop r12
    pop rbx
    ret

; int *solutionReset(Solution *obj, int *returnSize)
shuffleReset:
    push rbx
    push r12
    sub rsp, 8
    mov rbx, rdi
    mov r12, rsi                 ; 保存 returnSize
    mov rdi, [rbx + 8]           ; cur
    mov rsi, [rbx]               ; orig
    mov edx, [rbx + 16]
    shl edx, 2
    call memcpy wrt ..plt
    mov eax, [rbx + 16]
    mov [r12], eax
    mov rax, [rbx + 8]
    add rsp, 8
    pop r12
    pop rbx
    ret

; int *solutionShuffle(Solution *obj, int *returnSize)
shuffleShuffle:
    push rbx
    push r12
    push r13
    mov rbx, rdi                 ; obj
    mov r12, rsi                 ; returnSize
    mov r13d, [rbx + 16]         ; n
    mov [r12], r13d

    ; 先把 cur 重置为 orig（保证每次 shuffle 从原排列出发）
    mov rdi, [rbx + 8]
    mov rsi, [rbx]
    mov edx, r13d
    shl edx, 2
    call memcpy wrt ..plt

    mov r8d, [rbx + 20]          ; state
    mov r9, [rbx + 8]            ; cur
    mov ecx, r13d
    dec ecx                      ; i = n - 1
.loop:
    cmp ecx, 0
    jle .done
    ; xorshift32
    mov eax, r8d
    mov edx, eax
    shl edx, 13
    xor eax, edx
    mov edx, eax
    shr edx, 17
    xor eax, edx
    mov edx, eax
    shl edx, 5
    xor eax, edx
    mov r8d, eax
    ; j = state % (i + 1)
    xor edx, edx
    lea esi, [ecx + 1]
    div esi                      ; eax = 商, edx = 余数
    ; swap cur[i], cur[j]
    mov eax, [r9 + rcx * 4]
    mov r10d, [r9 + rdx * 4]
    mov [r9 + rcx * 4], r10d
    mov [r9 + rdx * 4], eax
    dec ecx
    jmp .loop
.done:
    mov [rbx + 20], r8d          ; 存回 state
    mov rax, [rbx + 8]
    pop r13
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits