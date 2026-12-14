; 975. Odd Even Jump
; int oddEvenJumps(int *arr, int n)
; O(n^2) 从右往左递推：nextOdd[i] = 右侧值 >= arr[i] 中最小且最靠左的下标，
; nextEven[i] = 右侧值 <= arr[i] 中最大且最靠左的下标。
; dpOdd[i] = dpEven[nextOdd[i]]，dpEven[i] = dpOdd[nextEven[i]]，从末尾出发值为 1。
section .text
global oddEvenJumps

oddEvenJumps:
    push rbp
    mov rbp, rsp
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8

    mov r15, rdi                ; arr
    mov r14d, esi               ; n
    cmp r14d, 1
    jle .one

    lea r12, [rel dpo975]
    lea r13, [rel dpe975]
    mov eax, r14d
    dec eax
    mov dword [r12 + rax * 4], 1
    mov dword [r13 + rax * 4], 1

    mov r11d, r14d
    sub r11d, 2                 ; i = n - 2
.loopi:
    cmp r11d, 0
    jl .done
    mov r8d, [r15 + r11 * 4]    ; arr[i]
    mov r9d, 0x7fffffff         ; 最小可跳跃值（odd）
    mov r10d, 0x80000000        ; 最大可跳跃值（even）
    mov edx, -1                 ; nextOdd
    mov ecx, -1                 ; nextEven
    mov eax, r11d
    inc eax                     ; j
.loopj:
    cmp eax, r14d
    jge .endj
    mov edi, [r15 + rax * 4]    ; arr[j]
    cmp edi, r8d
    jl .chk_even
    cmp edi, r9d
    jge .chk_even
    mov r9d, edi
    mov edx, eax
.chk_even:
    cmp edi, r8d
    jg .next_j
    cmp edi, r10d
    jle .next_j
    mov r10d, edi
    mov ecx, eax
.next_j:
    inc eax
    jmp .loopj
.endj:
    xor esi, esi
    test edx, edx
    js .skip_o
    mov esi, [r13 + rdx * 4]
.skip_o:
    mov [r12 + r11 * 4], esi
    xor esi, esi
    test ecx, ecx
    js .skip_e
    mov esi, [r12 + rcx * 4]
.skip_e:
    mov [r13 + r11 * 4], esi
    dec r11d
    jmp .loopi

.done:
    xor eax, eax                ; 统计所有可到达末尾的起始下标
    xor ecx, ecx
.sum_loop:
    cmp ecx, r14d
    jge .out
    add eax, [r12 + rcx * 4]
    inc ecx
    jmp .sum_loop
.one:
    mov eax, 1
.out:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    pop rbp
    ret

section .bss
dpo975: resd 10005
dpe975: resd 10005

section .note.GNU-stack noalloc noexec nowrite progbits
