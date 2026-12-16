; 901. Online Stock Span
; 结构体：{ int *p; int *s; int top; } —— p 0、s 8、top 16
; 单调递减栈：栈内保存 (价格, 跨度)，新价格把所有 <= 它的段合并。
; 最多 10^4 次调用，数组固定分配 10001 个 int。
section .text
global stockSpannerCreate
global stockSpannerNext

extern calloc
extern malloc

; StockSpanner *stockSpannerCreate(void)
stockSpannerCreate:
    push rbx
    mov edi, 1
    mov esi, 24
    call calloc wrt ..plt
    mov rbx, rax
    mov edi, 40004
    call malloc wrt ..plt
    mov [rbx], rax
    mov edi, 40004
    call malloc wrt ..plt
    mov [rbx + 8], rax
    mov dword [rbx + 16], 0
    mov rax, rbx
    pop rbx
    ret

; int stockSpannerNext(StockSpanner *obj, int price)
stockSpannerNext:
    mov r8, [rdi]                ; p
    mov r9, [rdi + 8]            ; s
    mov ecx, [rdi + 16]          ; top
    mov edx, 1                   ; cnt
.loop:
    test ecx, ecx
    jle .push
    cmp dword [r8 + rcx * 4 - 4], esi
    jg .push
    add edx, [r9 + rcx * 4 - 4]
    dec ecx
    jmp .loop
.push:
    mov [r8 + rcx * 4], esi
    mov [r9 + rcx * 4], edx
    inc ecx
    mov [rdi + 16], ecx
    mov eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits