; LeetCode 630. Course Schedule III
default rel
section .bss
heap630: resd 10005
section .text
global scheduleCourse
extern qsort

; cmp630(rdi = p1, esi = p2) -> 按 lastDay 升序
cmp630:
    mov rax, [rdi]
    mov rcx, [rsi]
    mov eax, [rax+4]
    mov ecx, [rcx+4]
    sub eax, ecx
    ret

; scheduleCourse(rdi = courses, esi = n, rdx = colSize) -> eax
scheduleCourse:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24
    mov r12, rdi
    mov r13d, esi
    mov edx, 8
    lea rcx, [rel cmp630]
    call qsort wrt ..plt
    lea r14, [rel heap630]
    xor r15d, r15d          ; 堆大小
    xor ebp, ebp            ; 已用时间
    xor ebx, ebx
.i:
    cmp ebx, r13d
    jge .done
    mov rax, [r12+rbx*8]
    mov r8d, [rax]          ; 课程时长
    mov r9d, [rax+4]        ; 截止日
    mov [rsp+8], r9d
    add ebp, r8d
    ; 入堆（最大堆）
    mov ecx, r15d
    inc r15d
.pup:
    cmp ecx, 0
    jle .pins
    mov eax, ecx
    dec eax
    shr eax, 1
    mov edx, [r14+rax*4]
    cmp edx, r8d
    jge .pins
    mov [r14+rcx*4], edx
    mov ecx, eax
    jmp .pup
.pins:
    mov [r14+rcx*4], r8d
    ; 超期则弹出最长课程
.wchk:
    cmp ebp, [rsp+8]
    jle .inext
    mov eax, [r14]
    dec r15d
    mov edx, [r14+r15*4]
    xor ecx, ecx
.ploop:
    mov r8d, ecx
    shl r8d, 1
    inc r8d
    cmp r8d, r15d
    jge .pend
    mov r9d, r8d
    inc r9d
    cmp r9d, r15d
    jge .onlyl
    mov r10d, [r14+r9*4]
    cmp r10d, [r14+r8*4]
    jle .onlyl
    mov r8d, r9d
.onlyl:
    mov r11d, [r14+r8*4]
    cmp r11d, edx
    jle .pend
    mov [r14+rcx*4], r11d
    mov ecx, r8d
    jmp .ploop
.pend:
    mov [r14+rcx*4], edx
    sub ebp, eax
    jmp .wchk
.inext:
    inc ebx
    jmp .i
.done:
    mov eax, r15d
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
