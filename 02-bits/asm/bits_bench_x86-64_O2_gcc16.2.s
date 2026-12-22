	.file	"bits.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.def	"cmp_double";	.scl	3;	.type	32;	.endef
	.seh_proc	"cmp_double"
"cmp_double":
	.seh_endprologue
	xor	eax, eax
	movsd	xmm1, QWORD PTR [rdx]
	movsd	xmm0, QWORD PTR [rcx]
	comisd	xmm0, xmm1
	seta	al
	xor	edx, edx
	comisd	xmm1, xmm0
	seta	dl
	sub	eax, edx
	ret
	.seh_endproc
	.p2align 4
	.globl	"bswap32"
	.def	"bswap32";	.scl	2;	.type	32;	.endef
	.seh_proc	"bswap32"
"bswap32":
	.seh_endprologue
	mov	eax, ecx
	bswap	eax
	ret
	.seh_endproc
	.p2align 4
	.globl	"is_pow2"
	.def	"is_pow2";	.scl	2;	.type	32;	.endef
	.seh_proc	"is_pow2"
"is_pow2":
	.seh_endprologue
	lea	rax, -1[rcx]
	test	rax, rcx
	sete	dl
	xor	eax, eax
	test	rcx, rcx
	setne	al
	and	eax, edx
	ret
	.seh_endproc
	.p2align 4
	.globl	"parity32"
	.def	"parity32";	.scl	2;	.type	32;	.endef
	.seh_proc	"parity32"
"parity32":
	.seh_endprologue
	mov	edx, ecx
	shr	edx, 16
	xor	edx, ecx
	mov	eax, edx
	shr	eax, 8
	xor	eax, edx
	mov	ecx, eax
	shr	ecx, 4
	xor	ecx, eax
	mov	eax, 27030
	and	ecx, 15
	shr	eax, cl
	and	eax, 1
	ret
	.seh_endproc
	.p2align 4
	.globl	"popcount32"
	.def	"popcount32";	.scl	2;	.type	32;	.endef
	.seh_proc	"popcount32"
"popcount32":
	.seh_endprologue
	mov	eax, ecx
	shr	eax
	and	eax, 1431655765
	sub	ecx, eax
	mov	edx, ecx
	shr	ecx, 2
	and	edx, 858993459
	and	ecx, 858993459
	add	edx, ecx
	mov	eax, edx
	shr	eax, 4
	add	eax, edx
	and	eax, 252645135
	imul	eax, eax, 16843009
	shr	eax, 24
	ret
	.seh_endproc
	.p2align 4
	.globl	"ctz32"
	.def	"ctz32";	.scl	2;	.type	32;	.endef
	.seh_proc	"ctz32"
"ctz32":
	.seh_endprologue
	xor	eax, eax
	xor	edx, edx
	rep bsf	eax, ecx
	test	ecx, ecx
	cmove	eax, edx
	ret
	.seh_endproc
	.p2align 4
	.globl	"clz32"
	.def	"clz32";	.scl	2;	.type	32;	.endef
	.seh_proc	"clz32"
"clz32":
	.seh_endprologue
	xor	edx, edx
	cmp	ecx, 65535
	mov	eax, ecx
	setbe	dl
	sal	edx, 4
	mov	ecx, edx
	sal	eax, cl
	xor	ecx, ecx
	cmp	eax, 16777215
	setbe	cl
	sal	ecx, 3
	sal	eax, cl
	or	edx, ecx
	xor	ecx, ecx
	cmp	eax, 268435455
	setbe	cl
	sal	ecx, 2
	sal	eax, cl
	or	edx, ecx
	xor	ecx, ecx
	cmp	eax, 1073741823
	setbe	cl
	add	ecx, ecx
	sal	eax, cl
	or	edx, ecx
	not	eax
	shr	eax, 31
	or	eax, edx
	ret
	.seh_endproc
	.p2align 4
	.globl	"next_pow2"
	.def	"next_pow2";	.scl	2;	.type	32;	.endef
	.seh_proc	"next_pow2"
"next_pow2":
	.seh_endprologue
	cmp	rcx, 1
	adc	rcx, -1
	mov	rdx, rcx
	shr	rdx
	or	rdx, rcx
	mov	rax, rdx
	shr	rax, 2
	or	rax, rdx
	mov	rdx, rax
	shr	rdx, 4
	or	rdx, rax
	mov	rax, rdx
	shr	rax, 8
	or	rax, rdx
	mov	rdx, rax
	shr	rdx, 16
	or	rdx, rax
	mov	rax, rdx
	shr	rax, 32
	or	rax, rdx
	add	rax, 1
	ret
	.seh_endproc
	.p2align 4
	.globl	"sign_extend"
	.def	"sign_extend";	.scl	2;	.type	32;	.endef
	.seh_proc	"sign_extend"
"sign_extend":
	.seh_endprologue
	mov	rax, rcx
	mov	ecx, 64
	sub	ecx, edx
	sal	rax, cl
	sar	rax, cl
	ret
	.seh_endproc
	.p2align 4
	.globl	"sat_add32"
	.def	"sat_add32";	.scl	2;	.type	32;	.endef
	.seh_proc	"sat_add32"
"sat_add32":
	.seh_endprologue
	movsxd	rax, ecx
	movsxd	rdx, edx
	add	rax, rdx
	mov	edx, 2147483647
	cmp	rax, rdx
	cmovg	rax, rdx
	mov	rdx, -2147483648
	cmp	rax, rdx
	cmovl	rax, rdx
	ret
	.seh_endproc
	.p2align 4
	.globl	"is_pow2_branchy"
	.def	"is_pow2_branchy";	.scl	2;	.type	32;	.endef
	.seh_proc	"is_pow2_branchy"
"is_pow2_branchy":
	.seh_endprologue
	test	rcx, rcx
	jne	.L20
	jmp	.L16
	.p2align 4
	.p2align 4,,10
	.p2align 3
.L15:
	test	cl, 1
	jne	.L16
	shr	rcx
.L20:
	cmp	rcx, 1
	jne	.L15
	mov	eax, 1
	ret
	.p2align 4,,10
	.p2align 3
.L16:
	xor	eax, eax
	ret
	.seh_endproc
	.p2align 4
	.globl	"sat_add32_branchy"
	.def	"sat_add32_branchy";	.scl	2;	.type	32;	.endef
	.seh_proc	"sat_add32_branchy"
"sat_add32_branchy":
	.seh_endprologue
	mov	eax, 2147483647
	movsxd	rcx, ecx
	movsxd	rdx, edx
	add	rcx, rdx
	cmp	rcx, 2147483647
	jg	.L21
	cmp	rcx, -2147483648
	mov	eax, -2147483648
	cmovge	eax, ecx
.L21:
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC4:
	.ascii "run %d: %.6f s, sum %llu\12\0"
	.align 8
.LC5:
	.ascii "median %.6f s, min %.6f, max %.6f, ns/element %.2f\12\0"
.LC8:
	.ascii "popcount32\0"
	.align 8
.LC9:
	.ascii "FAIL %-12s got %llu, want %llu\12\0"
.LC10:
	.ascii "parity32\0"
.LC11:
	.ascii "is_pow2*\0"
.LC12:
	.ascii "ctz32\0"
.LC13:
	.ascii "clz32\0"
.LC14:
	.ascii "log2\0"
.LC15:
	.ascii "next_pow2\0"
.LC16:
	.ascii "next_pow2_64\0"
.LC20:
	.ascii "sat_add32\0"
	.align 8
.LC21:
	.ascii "FAIL %-12s got %lld, want %lld\12\0"
.LC22:
	.ascii "sat_add32*\0"
.LC29:
	.ascii "FAIL next_pow2(%llu) = %llu\12\0"
.LC30:
	.ascii "FAILED: %d\12\0"
.LC31:
	.ascii "OK\0"
.LC32:
	.ascii "is_pow2\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
	push	r14
	.seh_pushreg	r14
	push	r13
	.seh_pushreg	r13
	push	r12
	.seh_pushreg	r12
	push	rbp
	.seh_pushreg	rbp
	push	rdi
	.seh_pushreg	rdi
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 288
	.seh_stackalloc	288
	movaps	XMMWORD PTR 192[rsp], xmm6
	.seh_savexmm	xmm6, 192
	movaps	XMMWORD PTR 208[rsp], xmm7
	.seh_savexmm	xmm7, 208
	movaps	XMMWORD PTR 224[rsp], xmm8
	.seh_savexmm	xmm8, 224
	movaps	XMMWORD PTR 240[rsp], xmm9
	.seh_savexmm	xmm9, 240
	movaps	XMMWORD PTR 256[rsp], xmm10
	.seh_savexmm	xmm10, 256
	movaps	XMMWORD PTR 272[rsp], xmm11
	.seh_savexmm	xmm11, 272
	.seh_endprologue
	mov	esi, ecx
	mov	rbx, rdx
	call	"__main"
	cmp	esi, 1
	jle	.L86
	mov	rax, QWORD PTR 8[rbx]
	cmp	BYTE PTR [rax], 45
	je	.L109
.L86:
	mov	esi, 1000000
	mov	eax, 14
	mov	ebx, 1
	.p2align 4
	.p2align 3
.L63:
	imul	r12d, ebx, 1664525
	mov	r9d, eax
	lea	ebx, 1013904223[r12]
	mov	eax, ebx
	mov	edx, ebx
	shr	eax
	and	eax, 1431655765
	sub	edx, eax
	mov	eax, edx
	shr	edx, 2
	and	eax, 858993459
	and	edx, 858993459
	add	eax, edx
	mov	edi, eax
	shr	edi, 4
	add	edi, eax
	and	edi, 252645135
	imul	edi, edi, 16843009
	shr	edi, 24
	mov	r8d, edi
	cmp	r9, r8
	je	.L31
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L110
.L32:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L31:
	mov	ecx, ebx
	mov	eax, ebx
	xor	r9d, r9d
	mov	r8d, 27030
	shr	ecx, 16
	xor	eax, ecx
	xor	al, ah
	setnp	r9b
	xor	ecx, ebx
	mov	eax, ecx
	shr	eax, 8
	xor	ecx, eax
	mov	eax, ecx
	shr	eax, 4
	xor	ecx, eax
	and	ecx, 15
	shr	r8d, cl
	and	r8d, 1
	cmp	r9, r8
	je	.L33
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L111
.L34:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L33:
	test	ebx, ebx
	je	.L87
	mov	ebp, ebx
	add	r12d, 1013904222
	lea	r14, -1[rbp]
	mov	r13, rbp
	and	r13, r14
	test	r12d, ebx
	jne	.L36
	test	r13, r13
	je	.L112
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L42
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
	cmp	rbp, 1
	je	.L50
.L40:
	xor	r9d, r9d
.L38:
	mov	r8, rbp
	jmp	.L48
	.p2align 4
	.p2align 4,,10
	.p2align 3
.L113:
	shr	r8
	cmp	r8, 1
	je	.L47
.L48:
	test	r8b, 1
	je	.L113
	xor	r8d, r8d
.L47:
	cmp	r9, r8
	je	.L108
.L49:
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jg	.L50
	lea	rdx, .LC11[rip]
	lea	rcx, .LC9[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
.L50:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L108:
	mov	rdx, r14
	shr	rdx
	or	rdx, r14
	mov	rax, rdx
	shr	rax, 2
	or	rax, rdx
	mov	rdx, rax
	shr	rdx, 4
	or	rdx, rax
	mov	rax, rdx
	shr	rax, 8
	or	rax, rdx
	mov	r13, rax
	shr	r13, 16
	or	r13, rax
	lea	r12, 1[r13]
.L35:
	mov	eax, ebx
	mov	r9d, 32
	not	eax
	sub	r9d, edi
	mov	edx, eax
	shr	edx
	and	edx, 1431655765
	sub	eax, edx
	mov	edx, eax
	shr	eax, 2
	and	edx, 858993459
	and	eax, 858993459
	add	eax, edx
	mov	r8d, eax
	shr	r8d, 4
	add	r8d, eax
	and	r8d, 252645135
	imul	r8d, r8d, 16843009
	shr	r8d, 24
	cmp	r9, r8
	je	.L51
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L114
.L52:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L51:
	test	ebx, ebx
	je	.L53
	bsr	r14d, ebx
	xor	edx, edx
	mov	eax, ebx
	xor	r14d, 31
	cmp	ebx, 65535
	setbe	dl
	mov	r9d, r14d
	sal	edx, 4
	mov	ecx, edx
	sal	eax, cl
	xor	ecx, ecx
	cmp	eax, 16777215
	setbe	cl
	sal	ecx, 3
	sal	eax, cl
	or	edx, ecx
	xor	ecx, ecx
	cmp	eax, 268435455
	setbe	cl
	sal	ecx, 2
	sal	eax, cl
	or	edx, ecx
	xor	ecx, ecx
	cmp	eax, 1073741823
	setbe	cl
	add	ecx, ecx
	sal	eax, cl
	or	edx, ecx
	mov	edi, eax
	not	edi
	shr	edi, 31
	or	edi, edx
	mov	r8d, edi
	cmp	r9, r8
	je	.L56
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L115
.L57:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L56:
	mov	r8d, 31
	mov	r9d, r8d
	sub	r8d, edi
	sub	r9d, r14d
	cmp	r9, r8
	je	.L53
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L116
.L58:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L53:
	cmp	r12, rbp
	jb	.L59
	test	r13, r12
	jne	.L59
	cmp	rbp, 1
	jbe	.L60
	shr	r12
	cmp	r12, rbp
	jb	.L60
	.p2align 4
	.p2align 3
.L59:
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L117
.L61:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L60:
	sub	esi, 1
	je	.L90
	imul	eax, ebx, 1664525
	lea	ecx, 1013904223[rax]
	call	"__popcountdi2"
	jmp	.L63
	.p2align 4,,10
	.p2align 3
.L87:
	mov	r12d, 1
	xor	r13d, r13d
	xor	ebp, ebp
	jmp	.L35
	.p2align 4,,10
	.p2align 3
.L117:
	mov	r9d, 1
	xor	r8d, r8d
	lea	rdx, .LC15[rip]
	lea	rcx, .LC9[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L61
	.p2align 4,,10
	.p2align 3
.L36:
	test	r13, r13
	jne	.L107
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L44
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
	cmp	rbp, 1
	je	.L108
.L45:
	mov	r9d, 1
	jmp	.L38
	.p2align 4,,10
	.p2align 3
.L114:
	lea	rdx, .LC8[rip]
	lea	rcx, .LC9[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L52
	.p2align 4,,10
	.p2align 3
.L110:
	lea	rdx, .LC8[rip]
	lea	rcx, .LC9[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L32
	.p2align 4,,10
	.p2align 3
.L111:
	lea	rdx, .LC10[rip]
	lea	rcx, .LC9[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L34
	.p2align 4,,10
	.p2align 3
.L115:
	lea	rdx, .LC13[rip]
	lea	rcx, .LC9[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L57
	.p2align 4,,10
	.p2align 3
.L116:
	lea	rdx, .LC14[rip]
	lea	rcx, .LC9[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L58
	.p2align 4,,10
	.p2align 3
.L42:
	mov	r9d, 1
	xor	r8d, r8d
	lea	rdx, .LC32[rip]
	lea	rcx, .LC9[rip]
	call	__mingw_printf
	add	DWORD PTR "fails"[rip], 1
.L107:
	cmp	rbp, 1
	jne	.L40
	mov	r8d, 1
	xor	r9d, r9d
	jmp	.L49
	.p2align 4,,10
	.p2align 3
.L44:
	xor	r9d, r9d
	mov	r8d, 1
	lea	rdx, .LC32[rip]
	lea	rcx, .LC9[rip]
	call	__mingw_printf
	add	DWORD PTR "fails"[rip], 1
	cmp	rbp, 1
	jne	.L45
	jmp	.L108
	.p2align 4,,10
	.p2align 3
.L112:
	cmp	rbp, 1
	jne	.L45
	mov	r12d, 1
	jmp	.L35
.L90:
	movabs	rsi, -7046029254386353131
	mov	r13d, 1000000
	movabs	rdi, 9223372036854775807
	movabs	rbp, 9223372036854775806
	jmp	.L62
	.p2align 4,,10
	.p2align 3
.L66:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L65:
	cmp	r12, 1
	mov	rax, r12
	adc	rax, -1
	mov	rdx, rax
	shr	rdx
	or	rax, rdx
	mov	rdx, rax
	shr	rdx, 2
	or	rax, rdx
	mov	rdx, rax
	shr	rdx, 4
	or	rax, rdx
	mov	rdx, rax
	shr	rdx, 8
	or	rax, rdx
	mov	rdx, rax
	shr	rdx, 16
	or	rax, rdx
	mov	rdx, rax
	shr	rdx, 32
	or	rax, rdx
	cmp	rbx, rax
	je	.L67
	mov	edx, DWORD PTR "fails"[rip]
	cmp	edx, 9
	jle	.L118
.L68:
	add	edx, 1
	mov	DWORD PTR "fails"[rip], edx
.L67:
	sub	r13d, 1
	je	.L119
.L62:
	mov	rdx, rsi
	sal	rdx, 13
	xor	rdx, rsi
	mov	rax, rdx
	shr	rax, 7
	xor	rax, rdx
	xor	edx, edx
	mov	rsi, rax
	sal	rsi, 17
	xor	rsi, rax
	mov	rax, rsi
	and	rax, rdi
	setne	dl
	mov	rbx, rax
	sub	rbx, rdx
	mov	rdx, rbx
	shr	rdx
	or	rbx, rdx
	mov	rdx, rbx
	shr	rdx, 2
	or	rbx, rdx
	mov	rdx, rbx
	shr	rdx, 4
	or	rbx, rdx
	mov	rdx, rbx
	shr	rdx, 8
	or	rbx, rdx
	mov	rdx, rbx
	shr	rdx, 16
	or	rbx, rdx
	mov	rdx, rbx
	shr	rdx, 32
	or	rbx, rdx
	lea	r12, 1[rbx]
	cmp	r12, rax
	jb	.L64
	test	rbx, r12
	jne	.L64
	test	rsi, rbp
	je	.L65
	mov	rdx, r12
	shr	rdx
	cmp	rdx, rax
	jb	.L65
	.p2align 4
	.p2align 3
.L64:
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jg	.L66
	mov	r9d, 1
	xor	r8d, r8d
	lea	rdx, .LC16[rip]
	lea	rcx, .LC9[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L66
	.p2align 4,,10
	.p2align 3
.L118:
	lea	rdx, .LC16[rip]
	mov	r9, r12
	lea	r8, 1[rax]
	lea	rcx, .LC9[rip]
	call	__mingw_printf
	mov	edx, DWORD PTR "fails"[rip]
	jmp	.L68
.L119:
	lea	rbp, 52[rsp]
	lea	r13, 92[rsp]
	movdqa	xmm0, XMMWORD PTR .LC17[rip]
	movabs	rax, 4294967298147483649
	mov	QWORD PTR 80[rsp], rax
	mov	r12d, 2147483647
	movaps	XMMWORD PTR 48[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC18[rip]
	mov	DWORD PTR 88[rsp], -1000000000
	movaps	XMMWORD PTR 64[rsp], xmm0
	.p2align 4
	.p2align 3
.L69:
	lea	rdi, 48[rsp]
	jmp	.L79
	.p2align 4,,10
	.p2align 3
.L72:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L71:
	cmp	rsi, 2147483647
	jg	.L92
	cmp	rsi, -2147483648
	jl	.L120
.L73:
	cmp	rbx, rsi
	je	.L77
.L74:
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L121
.L78:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L77:
	add	rdi, 4
	cmp	r13, rdi
	je	.L75
.L79:
	movsxd	rsi, DWORD PTR [rdi]
	mov	r9d, 2147483647
	add	rsi, r12
	cmp	rsi, 2147483647
	jg	.L70
.L76:
	movsxd	r9, esi
	cmp	rsi, -2147483648
	mov	rax, -2147483648
	cmovl	r9, rax
.L70:
	mov	ebx, 2147483647
	mov	rax, -2147483648
	cmp	rsi, rbx
	cmovle	rbx, rsi
	cmp	rbx, rax
	cmovl	rbx, rax
	movsxd	rbx, ebx
	cmp	rbx, r9
	je	.L71
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jg	.L72
	mov	r8, rbx
	lea	rdx, .LC20[rip]
	lea	rcx, .LC21[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L72
	.p2align 4,,10
	.p2align 3
.L121:
	mov	r9, rbx
	mov	r8, rsi
	lea	rdx, .LC22[rip]
	lea	rcx, .LC21[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L78
	.p2align 4,,10
	.p2align 3
.L92:
	mov	esi, 2147483647
	jmp	.L73
	.p2align 4,,10
	.p2align 3
.L75:
	cmp	r13, rbp
	je	.L80
	movsxd	r12, DWORD PTR 0[rbp]
	add	rbp, 4
	jmp	.L69
.L120:
	mov	rsi, -2147483648
	cmp	rbx, -2147483648
	jne	.L74
	add	rdi, 4
	cmp	r13, rdi
	je	.L75
	movsxd	rsi, DWORD PTR [rdi]
	add	rsi, r12
	jmp	.L76
.L80:
	movdqa	xmm0, XMMWORD PTR .LC23[rip]
	lea	rbx, 96[rsp]
	movaps	XMMWORD PTR 96[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC24[rip]
	movaps	XMMWORD PTR 112[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC25[rip]
	movaps	XMMWORD PTR 128[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC26[rip]
	movaps	XMMWORD PTR 144[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC27[rip]
	movaps	XMMWORD PTR 160[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC28[rip]
	movaps	XMMWORD PTR 176[rsp], xmm0
	.p2align 4
	.p2align 3
.L83:
	mov	rdx, QWORD PTR [rbx]
	cmp	rdx, 1
	mov	rax, rdx
	adc	rax, -1
	mov	rcx, rax
	shr	rcx
	or	rax, rcx
	mov	rcx, rax
	shr	rcx, 2
	or	rax, rcx
	mov	rcx, rax
	shr	rcx, 4
	or	rax, rcx
	mov	rcx, rax
	shr	rcx, 8
	or	rax, rcx
	mov	rcx, rax
	shr	rcx, 16
	or	rax, rcx
	mov	rcx, rax
	shr	rcx, 32
	or	rax, rcx
	lea	r8, 1[rax]
	cmp	r8, rdx
	jb	.L81
	test	rax, r8
	jne	.L81
	cmp	rdx, 1
	jbe	.L82
	mov	rax, r8
	shr	rax
	cmp	rax, rdx
	jb	.L82
	.p2align 4
	.p2align 3
.L81:
	lea	rcx, .LC29[rip]
	call	__mingw_printf
	add	DWORD PTR "fails"[rip], 1
.L82:
	add	rbx, 8
	lea	rax, 192[rsp]
	cmp	rax, rbx
	jne	.L83
	mov	ebx, DWORD PTR "fails"[rip]
	test	ebx, ebx
	jne	.L122
	lea	rcx, .LC31[rip]
	call	"puts"
	nop
.L25:
	movaps	xmm6, XMMWORD PTR 192[rsp]
	mov	eax, ebx
	movaps	xmm7, XMMWORD PTR 208[rsp]
	movaps	xmm8, XMMWORD PTR 224[rsp]
	movaps	xmm9, XMMWORD PTR 240[rsp]
	movaps	xmm10, XMMWORD PTR 256[rsp]
	movaps	xmm11, XMMWORD PTR 272[rsp]
	add	rsp, 288
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	pop	r14
	ret
.L122:
	mov	edx, ebx
	lea	rcx, .LC30[rip]
	mov	ebx, 1
	call	__mingw_printf
	jmp	.L25
.L109:
	lea	rsi, "a.0"[rip]
	mov	edx, -1831433054
	lea	rbx, 16777216[rsi]
	mov	rcx, rsi
	.p2align 6
	.p2align 4
	.p2align 3
.L27:
	mov	eax, edx
	add	rcx, 4
	sal	eax, 13
	xor	eax, edx
	mov	edx, eax
	shr	edx, 17
	xor	eax, edx
	mov	edx, eax
	sal	edx, 5
	xor	edx, eax
	mov	DWORD PTR -4[rcx], edx
	cmp	rbx, rcx
	jne	.L27
	movdqa	xmm11, XMMWORD PTR .LC1[rip]
	mov	edi, 1
	movdqa	xmm9, XMMWORD PTR .LC2[rip]
	movdqa	xmm10, XMMWORD PTR .LC3[rip]
.L29:
	lea	rdx, 48[rsp]
	mov	ecx, 1
	pxor	xmm6, xmm6
	call	"clock_gettime64"
	pxor	xmm0, xmm0
	mov	rax, rsi
	pxor	xmm1, xmm1
	cvtsi2sd	xmm6, DWORD PTR 56[rsp]
	mulsd	xmm6, QWORD PTR .LC0[rip]
	pxor	xmm8, xmm8
	cvtsi2sd	xmm0, QWORD PTR 48[rsp]
	addsd	xmm6, xmm0
	.p2align 4
	.p2align 3
.L28:
	movdqa	xmm0, XMMWORD PTR [rax]
	add	rax, 16
	movdqa	xmm2, xmm0
	psrld	xmm2, 1
	pand	xmm2, xmm11
	psubd	xmm0, xmm2
	movdqa	xmm2, xmm0
	pand	xmm0, xmm9
	psrld	xmm2, 2
	pand	xmm2, xmm9
	paddd	xmm0, xmm2
	movdqa	xmm2, xmm0
	psrld	xmm2, 4
	paddd	xmm2, xmm0
	pand	xmm2, xmm10
	movdqa	xmm0, xmm2
	pslld	xmm0, 8
	paddd	xmm0, xmm2
	movdqa	xmm2, xmm0
	pslld	xmm2, 16
	paddd	xmm0, xmm2
	psrld	xmm0, 24
	movdqa	xmm2, xmm0
	punpckldq	xmm0, xmm1
	punpckhdq	xmm2, xmm1
	paddq	xmm0, xmm2
	paddq	xmm8, xmm0
	cmp	rax, rbx
	jne	.L28
	lea	rdx, 48[rsp]
	mov	ecx, 1
	call	"clock_gettime64"
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	mov	edx, edi
	cvtsi2sd	xmm0, DWORD PTR 56[rsp]
	mulsd	xmm0, QWORD PTR .LC0[rip]
	cvtsi2sd	xmm1, QWORD PTR 48[rsp]
	lea	rcx, .LC4[rip]
	addsd	xmm0, xmm1
	subsd	xmm0, xmm6
	movq	r8, xmm0
	movsd	QWORD PTR 88[rsp+rdi*8], xmm0
	movdqa	xmm0, xmm8
	add	rdi, 1
	psrldq	xmm0, 8
	movq	xmm2, r8
	paddq	xmm8, xmm0
	movq	r9, xmm8
	call	__mingw_printf
	cmp	rdi, 6
	jne	.L29
	lea	r9, "cmp_double"[rip]
	mov	r8d, 8
	mov	edx, 5
	xor	ebx, ebx
	lea	rcx, 96[rsp]
	call	"qsort"
	movsd	xmm1, QWORD PTR 112[rsp]
	movsd	xmm0, QWORD PTR .LC6[rip]
	lea	rcx, .LC5[rip]
	movsd	xmm3, QWORD PTR 128[rsp]
	movsd	xmm2, QWORD PTR 96[rsp]
	mulsd	xmm0, xmm1
	movq	rdx, xmm1
	mulsd	xmm0, QWORD PTR .LC7[rip]
	movq	r9, xmm3
	movq	r8, xmm2
	movsd	QWORD PTR 32[rsp], xmm0
	call	__mingw_printf
	jmp	.L25
	.seh_endproc
.lcomm "a.0",16777216,32
.lcomm "fails",4,4
	.section .rdata,"dr"
	.align 8
.LC0:
	.long	-400107883
	.long	1041313291
	.align 16
.LC1:
	.long	1431655765
	.long	1431655765
	.long	1431655765
	.long	1431655765
	.align 16
.LC2:
	.long	858993459
	.long	858993459
	.long	858993459
	.long	858993459
	.align 16
.LC3:
	.long	252645135
	.long	252645135
	.long	252645135
	.long	252645135
	.align 8
.LC6:
	.long	0
	.long	1104006501
	.align 8
.LC7:
	.long	0
	.long	1049624576
	.align 16
.LC17:
	.long	2147483647
	.long	-2147483648
	.long	-1
	.long	0
	.align 16
.LC18:
	.long	1
	.long	12345
	.long	-12345
	.long	2147483646
	.align 16
.LC23:
	.quad	0
	.quad	1
	.align 16
.LC24:
	.quad	2
	.quad	3
	.align 16
.LC25:
	.quad	7
	.quad	8
	.align 16
.LC26:
	.quad	9
	.quad	2147483647
	.align 16
.LC27:
	.quad	2147483648
	.quad	4611686018427387903
	.align 16
.LC28:
	.quad	4611686018427387904
	.quad	-9223372036854775808
	.def	"__popcountdi2";	.scl	2;	.type	32;	.endef
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (GNU) 16.2.0"
	.def	"puts";	.scl	2;	.type	32;	.endef
	.def	"clock_gettime64";	.scl	2;	.type	32;	.endef
	.def	"qsort";	.scl	2;	.type	32;	.endef
