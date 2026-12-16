; 1286. Iterator for Combination
; 结构体：{ char *chars; int *idx; int n; int k; int alive; }
;   chars 0、idx 8、n 16、k 20、alive 24
; idx 保存当前组合在 chars 中的下标序列，next 返回当前组合后把 idx 推进到下一个。
section .text
global combinationIteratorCreate
global combinationIteratorNext
global combinationIteratorHasNext

extern malloc
extern strlen

; CombinationIterator *combinationIteratorCreate(char *characters, int combinationLength)
combinationIteratorCreate:
    push rbx
    push r12
    push r13
    push r14
    sub rsp, 8
    mov r12, rdi                 ; characters
    mov r13d, esi                ; k
    mov rdi, r12
    call strlen wrt ..plt
    mov r14d, eax                ; n
    mov edi, 32
    call malloc wrt ..plt
    mov rbx, rax
    mov [rbx], r12               ; chars
    mov [rbx + 16], r14d         ; n
    mov [rbx + 20], r13d         ; k
    mov edi, r13d
    shl edi, 2
    call malloc wrt ..plt
    mov [rbx + 8], rax           ; idx
    xor ecx, ecx
.init:
    cmp ecx, r13d
    jge .initdone
    mov [rax + rcx * 4], ecx
    inc ecx
    jmp .init
.initdone:
    xor ecx, ecx
    cmp r13d, r14d
    setle cl
    mov [rbx + 24], ecx          ; alive
    mov rax, rbx
    add rsp, 8
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

; bool combinationIteratorHasNext(CombinationIterator *obj)
combinationIteratorHasNext:
    mov eax, [rdi + 24]
    ret

; char *combinationIteratorNext(CombinationIterator *obj)
combinationIteratorNext:
    push rbx
    push r12
    push r13
    push r14
    sub rsp, 8
    mov rbx, rdi
    mov eax, [rbx + 20]          ; k
    lea edi, [eax + 1]
    call malloc wrt ..plt
    mov r12, rax                 ; 输出串
    mov r13d, [rbx + 20]         ; k
    mov r14, [rbx + 8]           ; idx
    mov r8, [rbx]                ; chars
    xor ecx, ecx
.fill:
    cmp ecx, r13d
    jge .filled
    mov edx, [r14 + rcx * 4]
    mov al, [r8 + rdx]
    mov [r12 + rcx], al
    inc ecx
    jmp .fill
.filled:
    mov byte [r12 + r13], 0
    ; 推进到下一个组合
    mov ecx, r13d
    dec ecx                      ; i = k - 1
.adv:
    test ecx, ecx
    js .exhaust
    mov eax, [rbx + 16]          ; n
    sub eax, r13d
    add eax, ecx                 ; 上限 n - k + i
    cmp [r14 + rcx * 4], eax
    jge .adv_prev
    inc dword [r14 + rcx * 4]
    lea edx, [ecx + 1]
.fix:
    cmp edx, r13d
    jge .adv_done
    mov eax, [r14 + rdx * 4 - 4]
    inc eax
    mov [r14 + rdx * 4], eax
    inc edx
    jmp .fix
.adv_prev:
    dec ecx
    jmp .adv
.exhaust:
    mov dword [rbx + 24], 0
.adv_done:
    mov rax, r12
    add rsp, 8
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits