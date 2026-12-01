	.file	"main.c"
	.intel_syntax noprefix
	.text
	.globl	"xorShiftRand"
	.type	"xorShiftRand", @function
"xorShiftRand":
.LFB11:
	.cfi_startproc
	mov	eax, DWORD PTR "x.0"[rip]
	mov	edx, eax
	sal	edx, 13
	xor	eax, edx
	mov	DWORD PTR "x.0"[rip], eax
	mov	edx, eax
	shr	edx, 17
	xor	eax, edx
	mov	DWORD PTR "x.0"[rip], eax
	mov	edx, eax
	sal	edx, 5
	xor	eax, edx
	mov	DWORD PTR "x.0"[rip], eax
	ret
	.cfi_endproc
.LFE11:
	.size	"xorShiftRand", .-"xorShiftRand"
	.globl	"generateStep"
	.type	"generateStep", @function
"generateStep":
.LFB12:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	mov	r11, rdi
	mov	rbx, rsi
	mov	r10d, 0
	jmp	.L3
	.p2align 4
.L5:
	add	eax, 1
.L8:
	cmp	eax, 1
	jg	.L23
	mov	edi, edx
	or	edi, eax
	je	.L5
	lea	edi, [r10+rdx]
	lea	esi, [r9+rax]
	cmp	edi, 4
	setbe	r8b
	mov	ecx, esi
	not	ecx
	shr	ecx, 31
	test	r8b, cl
	je	.L5
	cmp	esi, 4
	jg	.L5
	movsxd	rdi, edi
	lea	rcx, [rdi+rdi*4]
	lea	rcx, [r11+rcx*4]
	movsxd	rsi, esi
	add	ebp, DWORD PTR [rcx+rsi*4]
	jmp	.L5
.L23:
	add	edx, 1
.L13:
	cmp	edx, 1
	jg	.L24
	mov	eax, -1
	jmp	.L8
.L24:
	movsxd	rax, r10d
	lea	rax, [rax+rax*4]
	sal	rax, 2
	lea	rdx, [r11+rax]
	movsxd	rcx, r9d
	cmp	DWORD PTR [rdx+rcx*4], 1
	je	.L25
	cmp	ebp, 3
	je	.L26
	add	rax, rbx
	movsxd	rdx, r9d
	mov	DWORD PTR [rax+rdx*4], 0
.L11:
	add	r9d, 1
.L14:
	cmp	r9d, 4
	jg	.L27
	mov	edx, -1
	mov	ebp, 0
	jmp	.L13
.L25:
	sub	ebp, 2
	cmp	ebp, 1
	jbe	.L28
	add	rax, rbx
	movsxd	rdx, r9d
	mov	DWORD PTR [rax+rdx*4], 0
	jmp	.L11
.L28:
	add	rax, rbx
	mov	DWORD PTR [rax+rcx*4], 1
	jmp	.L11
.L26:
	add	rax, rbx
	movsxd	rdx, r9d
	mov	DWORD PTR [rax+rdx*4], 1
	jmp	.L11
.L27:
	add	r10d, 1
.L3:
	cmp	r10d, 4
	jg	.L29
	mov	r9d, 0
	jmp	.L14
.L29:
	mov	edi, 0
	jmp	.L15
	.p2align 6
.L16:
	movsxd	rax, edi
	lea	rax, [rax+rax*4]
	sal	rax, 2
	lea	rsi, [rbx+rax]
	add	rax, r11
	movsxd	rcx, edx
	mov	esi, DWORD PTR [rsi+rcx*4]
	mov	DWORD PTR [rax+rcx*4], esi
	add	edx, 1
.L17:
	cmp	edx, 4
	jle	.L16
	add	edi, 1
.L15:
	cmp	edi, 4
	jg	.L30
	mov	edx, 0
	jmp	.L17
.L30:
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE12:
	.size	"generateStep", .-"generateStep"
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"Generation %d:\n"
.LC1:
	.string	"O "
.LC2:
	.string	". "
	.text
	.globl	"main"
	.type	"main", @function
"main":
.LFB13:
	.cfi_startproc
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	sub	rsp, 224
	.cfi_def_cfa_offset 256
	mov	ebp, 0
	jmp	.L32
.L33:
	call	"xorShiftRand"
	and	eax, 1
	movsxd	rcx, ebx
	movsxd	rdx, ebp
	lea	rdx, [rdx+rdx*4]
	add	rdx, rcx
	mov	DWORD PTR [rsp+112+rdx*4], eax
	add	ebx, 1
.L34:
	cmp	ebx, 4
	jle	.L33
	add	ebp, 1
.L32:
	cmp	ebp, 4
	jg	.L45
	mov	ebx, 0
	jmp	.L34
.L45:
	mov	r12d, 0
	jmp	.L35
.L47:
	mov	edi, OFFSET FLAT:.LC1
	mov	eax, 0
	call	"printf"
.L38:
	add	ebx, 1
.L40:
	cmp	ebx, 4
	jg	.L46
	movsxd	rdx, ebx
	movsxd	rax, ebp
	lea	rax, [rax+rax*4]
	add	rax, rdx
	cmp	DWORD PTR [rsp+112+rax*4], 1
	je	.L47
	mov	edi, OFFSET FLAT:.LC2
	mov	eax, 0
	call	"printf"
	jmp	.L38
.L46:
	mov	edi, 10
	call	"putchar"
	add	ebp, 1
.L36:
	cmp	ebp, 4
	jg	.L48
	mov	ebx, 0
	jmp	.L40
.L48:
	mov	edi, 10
	call	"putchar"
	mov	rsi, rsp
	lea	rdi, [rsp+112]
	call	"generateStep"
.L35:
	cmp	r12d, 19
	jg	.L49
	add	r12d, 1
	mov	esi, r12d
	mov	edi, OFFSET FLAT:.LC0
	mov	eax, 0
	call	"printf"
	mov	ebp, 0
	jmp	.L36
.L49:
	mov	eax, 0
	add	rsp, 224
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE13:
	.size	"main", .-"main"
	.data
	.align 4
	.type	"x.0", @object
	.size	"x.0", 4
"x.0":
	.long	12345
	.ident	"GCC: (GNU) 16.2.1 20261029 (Red Hat 16.2.1-3)"
	.section	.note.GNU-stack,"",@progbits
