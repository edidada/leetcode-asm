; 341. Flatten Nested List Iterator
; NestedInteger 布局：isInteger 0、value 4、list 8、size 16
; 迭代器结构体：{ int *vals; int n; int idx; } —— vals 0、n 8、idx 12
; 创建时递归摊平到 vals 数组，之后 next/hasNext 均 O(1)。
section .text
global nestedIteratorCreate
global nestedIteratorNext
global nestedIteratorHasNext

extern malloc

; 内部：递归遍历。rdi = NestedInteger*, rsi = out[], rdx = &cnt
ni_walk:
    push rbx
    push r12
    push r13
    push r14
    push r15
    cmp dword [rdi], 0
    je .nested
    mov r15d, [rdx]              ; cnt
    mov eax, [rdi + 4]           ; value
    mov [rsi + r15 * 4], eax
    inc r15d
    mov [rdx], r15d
    jmp .ret
.nested:
    mov r14, rsi                 ; out
    mov r15, rdx                 ; &cnt
    mov r12, [rdi + 8]           ; list
    mov r13d, [rdi + 16]         ; size
    xor ebx, ebx
.loop:
    cmp ebx, r13d
    jge .ret
    mov rdi, [r12 + rbx * 8]
    mov rsi, r14
    mov rdx, r15
    call ni_walk
    inc ebx
    jmp .loop
.ret:
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

; NestedIterator *nestedIteratorCreate(NestedInteger **nestedList, int nestedListSize)
nestedIteratorCreate:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov r12, rdi                 ; nestedList
    mov r13d, esi                ; size
    mov edi, 16
    call malloc wrt ..plt
    mov rbx, rax
    mov edi, 80000               ; 20000 个 int
    call malloc wrt ..plt
    mov [rbx], rax
    mov dword [rbx + 8], 0
    mov dword [rbx + 12], 0
    xor r14d, r14d
.loop:
    cmp r14d, r13d
    jge .done
    mov rdi, [r12 + r14 * 8]
    mov rsi, [rbx]
    lea rdx, [rbx + 8]
    call ni_walk
    inc r14d
    jmp .loop
.done:
    mov rax, rbx
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

; bool nestedIteratorHasNext(NestedIterator *obj)
nestedIteratorHasNext:
    xor eax, eax
    mov ecx, [rdi + 12]
    cmp ecx, [rdi + 8]
    setl al
    ret

; int nestedIteratorNext(NestedIterator *obj)
nestedIteratorNext:
    mov rax, [rdi]
    mov ecx, [rdi + 12]
    mov eax, [rax + rcx * 4]
    inc dword [rdi + 12]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits