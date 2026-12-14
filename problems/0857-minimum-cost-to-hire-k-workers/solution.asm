; 857. Minimum Cost to Hire K Workers
; double mincostToHireWorkers(int *quality, int qualitySize, int *wage, int wageSize, int k)
; 按 wage/quality 升序排序（交叉相乘比较避免浮点），维护大小为 k 的 quality 最大堆：
; 当前工人是已考察区间里比值最大的，用它当基准，花费 = 前 k 大 quality 之和 * 它的 wage/quality。
section .text
global mincostToHireWorkers

extern qsort

; int cmp857(const void *a, const void *b) —— a.w * b.q 与 b.w * a.q 比较
cmp857:
    movsxd rax, dword [rdi + 4]
    movsxd rcx, dword [rsi]
    imul rax, rcx
    movsxd rdx, dword [rsi + 4]
    movsxd rcx, dword [rdi]
    imul rdx, rcx
    cmp rax, rdx
    jl .lt
    jg .gt
    xor eax, eax
    ret
.lt:
    mov eax, -1
    ret
.gt:
    mov eax, 1
    ret

mincostToHireWorkers:
    push rbp
    mov rbp, rsp
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    mov [rsp + 8], rdi           ; quality
    mov [rsp + 16], rdx          ; wage
    mov [rsp + 24], esi          ; n
    mov r14d, r8d                ; k（第 5 个参数，wageSize 未使用）

    lea rbx, [rel ww857]
    xor ecx, ecx
.build:
    cmp ecx, [rsp + 24]
    jge .built
    mov rax, [rsp + 8]
    mov edx, [rax + rcx * 4]
    mov [rbx + rcx * 8], edx
    mov rax, [rsp + 16]
    mov edx, [rax + rcx * 4]
    mov [rbx + rcx * 8 + 4], edx
    inc ecx
    jmp .build
.built:
    lea rdi, [rel ww857]
    mov esi, [rsp + 24]
    mov edx, 8
    lea rcx, [rel cmp857]
    call qsort wrt ..plt

    lea r12, [rel heap857]
    xor r13d, r13d               ; 堆大小
    xor r15d, r15d               ; quality 之和
    mov rax, 0x7fefffffffffffff    ; 最大双精度位模式
    mov [rel ans857], rax
    mov dword [rsp + 0], 0       ; i
.loop:
    mov ecx, [rsp + 0]
    cmp ecx, [rsp + 24]
    jge .done
    mov r8d, [rbx + rcx * 8]     ; q
    mov r9d, [rbx + rcx * 8 + 4] ; w

    mov eax, r13d                ; 入堆位置
    mov [r12 + rax * 4], r8d
    inc r13d
.sift_up:
    test eax, eax
    jz .push_done
    mov edx, eax
    shr edx, 1                   ; 父节点
    mov esi, [r12 + rdx * 4]
    cmp esi, r8d
    jge .push_done
    mov [r12 + rax * 4], esi
    mov [r12 + rdx * 4], r8d
    mov eax, edx
    jmp .sift_up
.push_done:
    movsxd rax, r8d
    add r15, rax
    cmp r13d, r14d
    jle .check
    mov r11d, [r12]              ; 堆顶（最大 quality）
    movsxd rax, r11d
    sub r15, rax
    dec r13d
    mov r10d, [r12 + r13 * 4]    ; 末尾元素上提
    mov [r12], r10d
    xor eax, eax
.sift_down:
    lea edx, [rax + rax + 1]
    cmp edx, r13d
    jge .sd_done
    lea esi, [rdx + 1]
    cmp esi, r13d
    jge .sd_cmp
    mov edi, [r12 + rdx * 4]
    cmp edi, [r12 + rsi * 4]
    jge .sd_cmp
    mov edx, esi
.sd_cmp:
    mov edi, [r12 + rdx * 4]
    cmp edi, r10d
    jle .sd_done
    mov [r12 + rax * 4], edi
    mov [r12 + rdx * 4], r10d
    mov eax, edx
    jmp .sift_down
.sd_done:
.check:
    cmp r13d, r14d
    jne .next
    cvtsi2sd xmm0, r15
    cvtsi2sd xmm1, r9
    mulsd xmm0, xmm1
    cvtsi2sd xmm2, r8
    divsd xmm0, xmm2
    comisd xmm0, [rel ans857]
    jae .next
    movsd [rel ans857], xmm0
.next:
    inc dword [rsp + 0]
    jmp .loop

.done:
    movsd xmm0, [rel ans857]
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    pop rbp
    ret

section .bss
ww857:  resd 20010
heap857: resd 10005
ans857: resq 1

section .note.GNU-stack noalloc noexec nowrite progbits
