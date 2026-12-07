; LeetCode 2807. Insert Greatest Common Divisors in Linked List
; struct ListNode *insertGreatestCommonDivisors(struct ListNode *head)
; 遍历相邻节点，在它们之间插入一个值为二者 gcd 的新节点。
; 为不依赖 libc，新节点来自静态节点池。
;
; System V AMD64 ABI: rdi = head, 返回值 rax

default rel

section .bss
align 8
gcd_node_pool:
    resb 160000                     ; 10000 个 {int val; struct ListNode *next;}

section .text
global insertGreatestCommonDivisors
insertGreatestCommonDivisors:
    push    rbx
    mov     rbx, rdi
    test    rdi, rdi
    jz      .done

    lea     r8, [rel gcd_node_pool]
    xor     r9d, r9d                ; 已使用节点数
    mov     r10, rdi                ; 当前节点

.loop:
    mov     r11, qword [r10 + 8]    ; 后继节点
    test    r11, r11
    jz      .done

    mov     eax, dword [r10]
    mov     ecx, dword [r11]
.gcd:
    test    ecx, ecx
    jz      .gcd_done
    xor     edx, edx
    div     ecx
    mov     eax, ecx
    mov     ecx, edx
    jmp     .gcd
.gcd_done:
    mov     edx, r9d
    shl     edx, 4
    add     rdx, r8                 ; 新节点地址
    mov     dword [rdx], eax
    mov     qword [rdx + 8], r11
    mov     qword [r10 + 8], rdx
    inc     r9d

    mov     r10, r11
    jmp     .loop

.done:
    mov     rax, rbx
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
