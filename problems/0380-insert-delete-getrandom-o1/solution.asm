; 380. Insert Delete GetRandom O(1)
; 结构体：{ int *arr; int *pos; int n; unsigned state; } —— arr 0、pos 8、n 16、state 20
; arr 存当前元素，pos[val + 200000] 存其在 arr 中的下标（-1 表示不存在）。
section .text
global randomizedSetCreate
global randomizedSetInsert
global randomizedSetRemove
global randomizedSetGetRandom

extern calloc
extern malloc
extern memset

; RandomizedSet *randomizedSetCreate(void)
randomizedSetCreate:
    push rbx
    push r12
    sub rsp, 8
    mov edi, 1
    mov esi, 24
    call calloc wrt ..plt
    mov rbx, rax
    mov dword [rbx + 20], 0x1B873593
    mov edi, 1200000             ; 300000 个 int
    call malloc wrt ..plt
    mov [rbx], rax
    mov edi, 1600004             ; 400001 个 int
    call malloc wrt ..plt
    mov [rbx + 8], rax
    mov rdi, rax
    mov esi, 255
    mov edx, 1600004
    call memset wrt ..plt
    mov rax, rbx
    add rsp, 8
    pop r12
    pop rbx
    ret

; bool randomizedSetInsert(RandomizedSet *obj, int val)
randomizedSetInsert:
    mov rax, [rdi + 8]           ; pos
    movsxd rcx, esi
    add rcx, 200000
    cmp dword [rax + rcx * 4], -1
    jne .exists
    mov rdx, [rdi]               ; arr
    mov r8d, [rdi + 16]          ; n
    mov [rdx + r8 * 4], esi
    mov [rax + rcx * 4], r8d
    inc dword [rdi + 16]
    mov eax, 1
    ret
.exists:
    xor eax, eax
    ret

; bool randomizedSetRemove(RandomizedSet *obj, int val)
randomizedSetRemove:
    mov rax, [rdi + 8]           ; pos
    movsxd rcx, esi
    add rcx, 200000
    mov edx, [rax + rcx * 4]     ; idx
    cmp edx, -1
    je .absent
    mov r8, [rdi]                ; arr
    mov r9d, [rdi + 16]
    dec r9d                      ; last index
    mov r10d, [r8 + r9 * 4]      ; last val
    mov [r8 + rdx * 4], r10d     ; arr[idx] = last
    movsxd r11, r10d
    add r11, 200000
    mov [rax + r11 * 4], edx     ; pos[last] = idx
    mov dword [rax + rcx * 4], -1
    mov [rdi + 16], r9d
    mov eax, 1
    ret
.absent:
    xor eax, eax
    ret

; int randomizedSetGetRandom(RandomizedSet *obj)
randomizedSetGetRandom:
    mov r9, [rdi]                ; arr
    mov ecx, [rdi + 16]          ; n
    mov r8d, [rdi + 20]          ; state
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
    mov [rdi + 20], r8d
    xor edx, edx
    div ecx
    mov eax, [r9 + rdx * 4]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits