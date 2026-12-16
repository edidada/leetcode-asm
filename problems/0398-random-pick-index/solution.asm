; 398. Random Pick Index
; 结构体：{ int *nums; int n; unsigned state; } —— nums 0、n 8、state 12
; 先数出现次数 cnt，取 k = rnd % cnt，再线性扫描找第 k 个匹配。
section .text
global pickIndexCreate
global pickIndexPick

extern malloc
extern memcpy

; Solution *solutionCreate(int *nums, int numsSize)
pickIndexCreate:
    push rbx
    push r12
    push r13
    mov r12, rdi
    mov r13d, esi
    mov edi, 16
    call malloc wrt ..plt
    mov rbx, rax
    mov [rbx + 8], r13d
    mov dword [rbx + 12], 0x2545F491
    mov edi, r13d
    shl edi, 2
    call malloc wrt ..plt
    mov [rbx], rax
    mov rdi, rax
    mov rsi, r12
    mov edx, r13d
    shl edx, 2
    call memcpy wrt ..plt
    mov rax, rbx
    pop r13
    pop r12
    pop rbx
    ret

; int solutionPick(Solution *obj, int target)
pickIndexPick:
    mov r9, [rdi]                ; nums
    mov ecx, [rdi + 8]           ; n
    xor eax, eax                 ; i
    xor r10d, r10d               ; cnt
.count:
    cmp eax, ecx
    jge .counted
    cmp [r9 + rax * 4], esi
    jne .cnext
    inc r10d
.cnext:
    inc eax
    jmp .count
.counted:
    test r10d, r10d
    jle .none
    ; xorshift32
    mov r8d, [rdi + 12]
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
    mov [rdi + 12], r8d
    xor edx, edx
    div r10d                     ; edx = k
    xor eax, eax                 ; i
    xor r11d, r11d               ; seen
.scan:
    cmp eax, ecx
    jge .none
    cmp [r9 + rax * 4], esi
    jne .snext
    cmp r11d, edx
    je .found
    inc r11d
.snext:
    inc eax
    jmp .scan
.found:
    ret
.none:
    mov eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits