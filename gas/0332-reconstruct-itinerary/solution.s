.intel_syntax noprefix
.globl findItinerary

.bss
.balign 8
nm332: .zero 4840
.balign 8
ef332: .zero 24200
.balign 8
et332: .zero 24200
.balign 8
eu332: .zero 6050
.balign 8
so332: .zero 2440
.balign 8
ptr332: .zero 2440
.balign 8
stk332: .zero 24200
.balign 8
out332: .zero 24200
.balign 8
ret332: .zero 48400
.balign 8
spt332: .zero 4
.balign 8
ne332: .zero 4

.section .rodata
jfk332:
  .ascii "JFK"
  .byte 0

.text
# rdi=a rsi=b -> eax -1/0/1
scmp332:
push rbx
mov r11, rdi
mov rdx, rsi
L_scmp332__l:
movzx eax, byte ptr [r11]
movzx ebx, byte ptr [rdx]
cmp eax, ebx
jl L_scmp332__lt
jg L_scmp332__gt
test eax, eax
jz L_scmp332__eq
inc r11
inc rdx
jmp L_scmp332__l
L_scmp332__lt:
mov eax, -1
pop rbx
ret
L_scmp332__gt:
mov eax, 1
pop rbx
ret
L_scmp332__eq:
xor eax, eax
pop rbx
ret

# rdi = name -> eax = index (adds if new)
addnm332:
push rbx
xor ebx, ebx
L_addnm332__scan:
mov ecx, [rip+ne332]
cmp ebx, ecx
jge L_addnm332__new
lea rax, [rip+nm332]
mov rsi, [rax+rbx*8]
mov r8, rdi
mov r9, rsi
L_addnm332__cmp:
movzx eax, byte ptr [r8]
movzx ecx, byte ptr [r9]
cmp eax, ecx
jne L_addnm332__neq
test eax, eax
jz L_addnm332__found
inc r8
inc r9
jmp L_addnm332__cmp
L_addnm332__neq:
inc ebx
jmp L_addnm332__scan
L_addnm332__found:
mov eax, ebx
pop rbx
ret
L_addnm332__new:
lea rax, [rip+nm332]
mov ecx, [rip+ne332]
mov [rax+rcx*8], rdi
inc ecx
mov [rip+ne332], ecx
mov eax, ecx
dec eax
pop rbx
ret

# rdi = name -> eax = index or -1
idx332:
push rbx
push rbp
push r12
mov r12, rdi
xor ebx, ebx
L_idx332__l:
mov eax, [rip+ne332]
cmp ebx, eax
jge L_idx332__nf
lea rax, [rip+nm332]
mov rdi, [rax+rbx*8]
mov rsi, r12
call scmp332
test eax, eax
jz L_idx332__f
inc ebx
jmp L_idx332__l
L_idx332__f:
mov eax, ebx
pop r12
pop rbp
pop rbx
ret
L_idx332__nf:
mov eax, -1
pop r12
pop rbp
pop rbx
ret

findItinerary:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 40
mov r12, rdi
mov r13d, esi
mov [rsp+8], rcx
mov dword ptr [rip+ne332], 0
mov dword ptr [rip+spt332], 0
xor r14d, r14d
L_findItinerary__nm:
cmp r14d, r13d
jge L_findItinerary__nmd
mov rax, [r12+r14*8]
mov rdi, [rax]
call addnm332
mov rax, [r12+r14*8]
mov rdi, [rax+8]
call addnm332
inc r14d
jmp L_findItinerary__nm
L_findItinerary__nmd:
mov ecx, 1
L_findItinerary__s1:
mov eax, [rip+ne332]
cmp ecx, eax
jge L_findItinerary__s1d
lea r9, [rip+nm332]
mov r10, [r9+rcx*8]
mov r8d, ecx
L_findItinerary__s2:
test r8d, r8d
jle L_findItinerary__ins
mov rdi, [r9+r8*8-8]
mov rsi, r10
call scmp332
cmp eax, 0
jle L_findItinerary__ins
mov rax, [r9+r8*8-8]
mov [r9+r8*8], rax
dec r8d
jmp L_findItinerary__s2
L_findItinerary__ins:
mov [r9+r8*8], r10
inc ecx
jmp L_findItinerary__s1
L_findItinerary__s1d:
lea r9, [rip+ef332]
lea r10, [rip+et332]
lea r11, [rip+eu332]
xor r14d, r14d
L_findItinerary__eb:
cmp r14d, r13d
jge L_findItinerary__ebd
mov rax, [r12+r14*8]
mov rdi, [rax]
call idx332
lea r9, [rip+ef332]
mov [r9+r14*4], eax
mov rax, [r12+r14*8]
mov rdi, [rax+8]
call idx332
lea r10, [rip+et332]
mov [r10+r14*4], eax
lea r11, [rip+eu332]
mov byte ptr [r11+r14], 0
inc r14d
jmp L_findItinerary__eb
L_findItinerary__ebd:
mov ecx, 1
L_findItinerary__e1:
cmp ecx, r13d
jge L_findItinerary__e1d
mov r8d, ecx
L_findItinerary__e2:
test r8d, r8d
jle L_findItinerary__eins
lea r9, [rip+ef332]
mov eax, [r9+r8*4-4]
mov edx, [r9+r8*4]
cmp eax, edx
jl L_findItinerary__eins
jg L_findItinerary__shift
lea r10, [rip+et332]
mov eax, [r10+r8*4-4]
mov edx, [r10+r8*4]
cmp eax, edx
jle L_findItinerary__eins
L_findItinerary__shift:
mov eax, [r9+r8*4-4]
mov edx, [r9+r8*4]
mov [r9+r8*4-4], edx
mov [r9+r8*4], eax
lea r10, [rip+et332]
mov eax, [r10+r8*4-4]
mov edx, [r10+r8*4]
mov [r10+r8*4-4], edx
mov [r10+r8*4], eax
lea r11, [rip+eu332]
mov al, [r11+r8-1]
mov dl, [r11+r8]
mov [r11+r8-1], dl
mov [r11+r8], al
dec r8d
jmp L_findItinerary__e2
L_findItinerary__eins:
inc ecx
jmp L_findItinerary__e1
L_findItinerary__e1d:
# start offsets
lea r9, [rip+so332]
xor ecx, ecx
xor edx, edx
L_findItinerary__o1:
mov eax, [rip+ne332]
cmp ecx, eax
jge L_findItinerary__o1d
L_findItinerary__adv:
cmp edx, r13d
jge L_findItinerary__advd
lea r11, [rip+ef332]
mov eax, [r11+rdx*4]
cmp eax, ecx
jge L_findItinerary__advd
inc edx
jmp L_findItinerary__adv
L_findItinerary__advd:
mov [r9+rcx*4], edx
inc ecx
jmp L_findItinerary__o1
L_findItinerary__o1d:
mov edx, r13d
mov [r9+rcx*4], edx
# ptr = so
xor ecx, ecx
L_findItinerary__cp:
mov eax, [rip+ne332]
cmp ecx, eax
jg L_findItinerary__cpd
lea r9, [rip+so332]
mov edx, [r9+rcx*4]
lea r10, [rip+ptr332]
mov [r10+rcx*4], edx
inc ecx
jmp L_findItinerary__cp
L_findItinerary__cpd:
lea rdi, [rip+jfk332]
call idx332
mov [rip+stk332], eax
mov dword ptr [rip+spt332], 1
xor r14d, r14d
L_findItinerary__h1:
mov eax, [rip+spt332]
test eax, eax
jz L_findItinerary__h1d
lea r9, [rip+stk332]
mov ebx, [r9+rax*4-4]
lea r10, [rip+ptr332]
mov r11d, [r10+rbx*4]
lea r11, [rip+ptr332]
mov r11d, [r11+rbx*4]
L_findItinerary__hv:
lea rdx, [rip+so332]
mov ecx, [rdx+rbx*4+4]
cmp r11d, ecx
jge L_findItinerary__pop
lea r8, [rip+eu332]
cmp byte ptr [r8+r11], 0
je L_findItinerary__take
inc r11d
lea r9, [rip+ptr332]
mov [r9+rbx*4], r11d
jmp L_findItinerary__h1
L_findItinerary__take:
mov byte ptr [r8+r11], 1
lea r8, [rip+et332]
mov eax, [r8+r11*4]
inc r11d
lea r9, [rip+ptr332]
mov [r9+rbx*4], r11d
mov ecx, [rip+spt332]
lea r9, [rip+stk332]
mov [r9+rcx*4], eax
inc ecx
mov [rip+spt332], ecx
jmp L_findItinerary__h1
L_findItinerary__pop:
lea r8, [rip+out332]
mov [r8+r14*4], ebx
inc r14d
mov ecx, [rip+spt332]
dec ecx
mov [rip+spt332], ecx
jmp L_findItinerary__h1
L_findItinerary__h1d:
mov rax, [rsp+8]
mov [rax], r14d
lea r8, [rip+ret332]
xor ecx, ecx
L_findItinerary__rv:
cmp ecx, r14d
jge L_findItinerary__rvd
mov eax, r14d
sub eax, ecx
dec eax
lea r9, [rip+out332]
movsxd rdx, dword ptr [r9+rax*4]
lea r10, [rip+nm332]
mov rdx, [r10+rdx*8]
mov [r8+rcx*8], rdx
inc ecx
jmp L_findItinerary__rv
L_findItinerary__rvd:
lea rax, [rip+ret332]
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
