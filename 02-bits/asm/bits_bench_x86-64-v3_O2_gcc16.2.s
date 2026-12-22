	.file	"bits.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.def	"cmp_double";	.scl	3;	.type	32;	.endef
	.seh_proc	"cmp_double"
"cmp_double":
	.seh_endprologue
	xor	eax, eax
	vmovsd	xmm1, QWORD PTR [rdx]
	vmovsd	xmm0, QWORD PTR [rcx]
	vcomisd	xmm0, xmm1
	seta	al
	xor	edx, edx
	vcomisd	xmm1, xmm0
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
	blsr	rax, rcx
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
	mov	edx, eax
	shr	edx, 4
	xor	edx, eax
	mov	eax, 27030
	and	edx, 15
	shrx	eax, eax, edx
	and	eax, 1
	ret
	.seh_endproc
	.p2align 4
	.globl	"popcount32"
	.def	"popcount32";	.scl	2;	.type	32;	.endef
	.seh_proc	"popcount32"
"popcount32":
	.seh_endprologue
	xor	eax, eax
	popcnt	eax, ecx
	ret
	.seh_endproc
	.p2align 4
	.globl	"ctz32"
	.def	"ctz32";	.scl	2;	.type	32;	.endef
	.seh_proc	"ctz32"
"ctz32":
	.seh_endprologue
	xor	eax, eax
	tzcnt	eax, ecx
	and	eax, 31
	ret
	.seh_endproc
	.p2align 4
	.globl	"clz32"
	.def	"clz32";	.scl	2;	.type	32;	.endef
	.seh_proc	"clz32"
"clz32":
	.seh_endprologue
	xor	eax, eax
	cmp	ecx, 65535
	setbe	al
	xor	r8d, r8d
	sal	eax, 4
	shlx	ecx, ecx, eax
	cmp	ecx, 16777215
	setbe	r8b
	sal	r8d, 3
	or	eax, r8d
	shlx	ecx, ecx, r8d
	mov	edx, eax
	xor	eax, eax
	cmp	ecx, 268435455
	setbe	al
	sal	eax, 2
	shlx	ecx, ecx, eax
	or	edx, eax
	xor	eax, eax
	cmp	ecx, 1073741823
	setbe	al
	add	eax, eax
	or	edx, eax
	shlx	eax, ecx, eax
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
	mov	eax, 64
	sub	eax, edx
	shlx	rcx, rcx, rax
	sarx	rax, rcx, rax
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
.LC1:
	.ascii "run %d: %.6f s, sum %llu\12\0"
	.align 8
.LC2:
	.ascii "median %.6f s, min %.6f, max %.6f, ns/element %.2f\12\0"
.LC5:
	.ascii "popcount32\0"
	.align 8
.LC6:
	.ascii "FAIL %-12s got %llu, want %llu\12\0"
.LC7:
	.ascii "parity32\0"
.LC8:
	.ascii "is_pow2\0"
.LC9:
	.ascii "is_pow2*\0"
.LC10:
	.ascii "ctz32\0"
.LC11:
	.ascii "clz32\0"
.LC12:
	.ascii "log2\0"
.LC13:
	.ascii "next_pow2\0"
.LC14:
	.ascii "next_pow2_64\0"
.LC17:
	.ascii "sat_add32\0"
	.align 8
.LC18:
	.ascii "FAIL %-12s got %lld, want %lld\12\0"
.LC19:
	.ascii "sat_add32*\0"
.LC23:
	.ascii "FAIL next_pow2(%llu) = %llu\12\0"
.LC24:
	.ascii "FAILED: %d\12\0"
.LC25:
	.ascii "OK\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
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
	sub	rsp, 232
	.seh_stackalloc	232
	vmovaps	XMMWORD PTR 192[rsp], xmm6
	.seh_savexmm	xmm6, 192
	vmovaps	XMMWORD PTR 208[rsp], xmm7
	.seh_savexmm	xmm7, 208
	.seh_endprologue
	mov	esi, ecx
	mov	rbx, rdx
	call	"__main"
	cmp	esi, 1
	jle	.L91
	mov	rax, QWORD PTR 8[rbx]
	cmp	BYTE PTR [rax], 45
	je	.L123
.L91:
	mov	esi, 1000000
	mov	edi, 14
	mov	r9d, 14
	mov	ebx, 1
	.p2align 4
	.p2align 3
.L65:
	imul	ebp, ebx, 1664525
	mov	r8d, edi
	lea	ebx, 1013904223[rbp]
	cmp	r9, r8
	je	.L31
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L124
.L32:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L31:
	mov	eax, ebx
	xor	r9d, r9d
	mov	r8d, 27030
	shr	eax, 16
	popcnt	r9d, ebx
	and	r9d, 1
	xor	eax, ebx
	mov	edx, eax
	shr	edx, 8
	xor	eax, edx
	mov	edx, eax
	shr	edx, 4
	xor	eax, edx
	and	eax, 15
	shrx	r8d, r8d, eax
	and	r8d, 1
	cmp	r9, r8
	je	.L33
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L125
.L34:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L33:
	test	ebx, ebx
	je	.L35
	mov	r12d, ebx
	add	ebp, 1013904222
	lea	r13, -1[r12]
	mov	r9, r12
	and	r9, r13
	test	ebp, ebx
	jne	.L36
	test	r9, r9
	je	.L37
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L92
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
	cmp	r12, 1
	je	.L89
.L44:
	xor	ebp, ebp
.L40:
	mov	r8, r12
	jmp	.L49
	.p2align 4
	.p2align 4,,10
	.p2align 3
.L126:
	shr	r8
	cmp	r8, 1
	je	.L48
.L49:
	test	r8b, 1
	je	.L126
	xor	r8d, r8d
.L48:
	cmp	rbp, r8
	je	.L127
.L45:
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L53
.L89:
	mov	ecx, ebx
	mov	edx, 32
	add	eax, 1
	not	ecx
	sub	edx, edi
	mov	DWORD PTR "fails"[rip], eax
	popcnt	ecx, ecx
	cmp	ecx, edx
	je	.L47
.L54:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L47:
	xor	r9d, r9d
	xor	edx, edx
	lzcnt	r9d, ebx
	cmp	ebx, 65535
	mov	rbp, r9
	setbe	dl
	xor	ecx, ecx
	sal	edx, 4
	shlx	eax, ebx, edx
	cmp	eax, 16777215
	setbe	cl
	sal	ecx, 3
	or	edx, ecx
	shlx	eax, eax, ecx
	xor	ecx, ecx
	cmp	eax, 268435455
	setbe	cl
	sal	ecx, 2
	or	edx, ecx
	shlx	eax, eax, ecx
	xor	ecx, ecx
	cmp	eax, 1073741823
	setbe	cl
	add	ecx, ecx
	shlx	edi, eax, ecx
	not	edi
	or	edx, ecx
	shr	edi, 31
	or	edi, edx
	mov	r8d, edi
	cmp	r9, r8
	je	.L58
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L128
.L59:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L58:
	mov	rdx, r13
	mov	r8d, 31
	shr	rdx
	mov	r9d, r8d
	sub	r8d, edi
	or	rdx, r13
	sub	r9d, ebp
	mov	rax, rdx
	shr	rax, 2
	or	rax, rdx
	mov	rdx, rax
	shr	rdx, 4
	or	rdx, rax
	mov	rax, rdx
	shr	rax, 8
	or	rax, rdx
	mov	rdi, rax
	shr	rdi, 16
	or	rdi, rax
	lea	rbp, 1[rdi]
	cmp	r9, r8
	je	.L60
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L129
.L61:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L60:
	cmp	rbp, r12
	jb	.L62
	test	rdi, rbp
	jne	.L62
	cmp	r12, 1
	je	.L35
	shr	rbp
	cmp	rbp, r12
	jb	.L35
.L62:
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L130
.L63:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L35:
	sub	esi, 1
	je	.L96
	imul	r9d, ebx, 1664525
	add	r9d, 1013904223
	popcnt	r9d, r9d
	mov	edi, r9d
	jmp	.L65
	.p2align 4,,10
	.p2align 3
.L130:
	mov	r9d, 1
	xor	r8d, r8d
	lea	rdx, .LC13[rip]
	lea	rcx, .LC6[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L63
	.p2align 4,,10
	.p2align 3
.L36:
	test	r9, r9
	jne	.L41
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L93
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
	cmp	r12, 1
	je	.L42
.L46:
	mov	ebp, 1
	jmp	.L40
	.p2align 4,,10
	.p2align 3
.L124:
	lea	rdx, .LC5[rip]
	lea	rcx, .LC6[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L32
	.p2align 4,,10
	.p2align 3
.L53:
	mov	r9, rbp
	lea	rdx, .LC9[rip]
	lea	rcx, .LC6[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	mov	r9d, 32
	mov	r8d, ebx
	not	r8d
	sub	r9d, edi
	add	eax, 1
	popcnt	r8d, r8d
	mov	DWORD PTR "fails"[rip], eax
	cmp	r9, r8
	je	.L47
.L87:
	cmp	eax, 9
	jg	.L54
.L51:
	lea	rdx, .LC5[rip]
	lea	rcx, .LC6[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L54
	.p2align 4,,10
	.p2align 3
.L125:
	lea	rdx, .LC7[rip]
	lea	rcx, .LC6[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L34
	.p2align 4,,10
	.p2align 3
.L127:
	mov	r9d, 32
	mov	r8d, ebx
	not	r8d
	sub	r9d, edi
	popcnt	r8d, r8d
	cmp	r8, r9
	je	.L47
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L87
	.p2align 4,,10
	.p2align 3
.L93:
	mov	ebp, 1
.L38:
	mov	r8, rbp
	lea	rdx, .LC8[rip]
	lea	rcx, .LC6[rip]
	call	__mingw_printf
	add	DWORD PTR "fails"[rip], 1
	cmp	r12, 1
	jne	.L40
	cmp	rbp, 1
	je	.L42
	mov	r8d, 1
	jmp	.L45
	.p2align 4,,10
	.p2align 3
.L128:
	lea	rdx, .LC11[rip]
	lea	rcx, .LC6[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L59
	.p2align 4,,10
	.p2align 3
.L129:
	lea	rdx, .LC12[rip]
	lea	rcx, .LC6[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L61
	.p2align 4,,10
	.p2align 3
.L92:
	xor	ebp, ebp
	mov	r9d, 1
	jmp	.L38
.L41:
	mov	r8d, 1
	xor	ebp, ebp
	cmp	r12, 1
	jne	.L44
	jmp	.L45
	.p2align 4,,10
	.p2align 3
.L37:
	cmp	r12, 1
	jne	.L46
	jmp	.L47
.L96:
	movabs	rsi, -7046029254386353131
	mov	r13d, 1000000
	movabs	rdi, 9223372036854775807
	movabs	rbp, 9223372036854775806
	jmp	.L64
	.p2align 4,,10
	.p2align 3
.L68:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L67:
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
	je	.L69
	mov	edx, DWORD PTR "fails"[rip]
	cmp	edx, 9
	jle	.L131
.L70:
	add	edx, 1
	mov	DWORD PTR "fails"[rip], edx
.L69:
	sub	r13d, 1
	je	.L132
.L64:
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
	jb	.L66
	test	rbx, r12
	jne	.L66
	test	rsi, rbp
	je	.L67
	mov	rdx, r12
	shr	rdx
	cmp	rdx, rax
	jb	.L67
	.p2align 4
	.p2align 3
.L66:
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jg	.L68
	mov	r9d, 1
	xor	r8d, r8d
	lea	rdx, .LC14[rip]
	lea	rcx, .LC6[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L68
	.p2align 4,,10
	.p2align 3
.L131:
	lea	rdx, .LC14[rip]
	mov	r9, r12
	lea	r8, 1[rax]
	lea	rcx, .LC6[rip]
	call	__mingw_printf
	mov	edx, DWORD PTR "fails"[rip]
	jmp	.L70
.L132:
	lea	rbp, 52[rsp]
	lea	r13, 92[rsp]
	movabs	rax, 4294967298147483649
	vmovdqu	ymm0, YMMWORD PTR .LC15[rip]
	mov	QWORD PTR 80[rsp], rax
	mov	r12d, 2147483647
	mov	DWORD PTR 88[rsp], -1000000000
	vmovdqu	YMMWORD PTR 48[rsp], ymm0
	.p2align 4
	.p2align 3
.L71:
	lea	rdi, 48[rsp]
	jmp	.L81
	.p2align 4,,10
	.p2align 3
.L74:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L73:
	cmp	rsi, 2147483647
	jg	.L98
	cmp	rsi, -2147483648
	jl	.L133
.L75:
	cmp	rbx, rsi
	je	.L79
.L76:
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jle	.L134
.L80:
	add	eax, 1
	mov	DWORD PTR "fails"[rip], eax
.L79:
	add	rdi, 4
	cmp	r13, rdi
	je	.L77
.L81:
	movsxd	rsi, DWORD PTR [rdi]
	mov	r9d, 2147483647
	add	rsi, r12
	cmp	rsi, 2147483647
	jg	.L72
.L78:
	movsxd	r9, esi
	cmp	rsi, -2147483648
	mov	rax, -2147483648
	cmovl	r9, rax
.L72:
	mov	ebx, 2147483647
	mov	rax, -2147483648
	cmp	rsi, rbx
	cmovle	rbx, rsi
	cmp	rbx, rax
	cmovl	rbx, rax
	movsxd	rbx, ebx
	cmp	rbx, r9
	je	.L73
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jg	.L74
	mov	r8, rbx
	lea	rdx, .LC17[rip]
	lea	rcx, .LC18[rip]
	vzeroupper
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L74
	.p2align 4,,10
	.p2align 3
.L134:
	mov	r9, rbx
	mov	r8, rsi
	vzeroupper
	lea	rdx, .LC19[rip]
	lea	rcx, .LC18[rip]
	call	__mingw_printf
	mov	eax, DWORD PTR "fails"[rip]
	jmp	.L80
	.p2align 4,,10
	.p2align 3
.L98:
	mov	esi, 2147483647
	jmp	.L75
	.p2align 4,,10
	.p2align 3
.L77:
	cmp	r13, rbp
	je	.L82
	movsxd	r12, DWORD PTR 0[rbp]
	add	rbp, 4
	jmp	.L71
.L133:
	mov	rsi, -2147483648
	cmp	rbx, -2147483648
	jne	.L76
	add	rdi, 4
	cmp	r13, rdi
	je	.L77
	movsxd	rsi, DWORD PTR [rdi]
	add	rsi, r12
	jmp	.L78
.L82:
	vmovdqu	ymm0, YMMWORD PTR .LC20[rip]
	lea	rbx, 96[rsp]
	vmovdqu	YMMWORD PTR 96[rsp], ymm0
	vmovdqu	ymm0, YMMWORD PTR .LC21[rip]
	vmovdqu	YMMWORD PTR 128[rsp], ymm0
	vmovdqu	ymm0, YMMWORD PTR .LC22[rip]
	vmovdqu	YMMWORD PTR 160[rsp], ymm0
	vzeroupper
	.p2align 4
	.p2align 3
.L85:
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
	jb	.L83
	test	rax, r8
	jne	.L83
	cmp	rdx, 1
	jbe	.L84
	mov	rax, r8
	shr	rax
	cmp	rax, rdx
	jb	.L84
	.p2align 4
	.p2align 3
.L83:
	lea	rcx, .LC23[rip]
	call	__mingw_printf
	add	DWORD PTR "fails"[rip], 1
.L84:
	add	rbx, 8
	lea	rax, 192[rsp]
	cmp	rax, rbx
	jne	.L85
	mov	ebx, DWORD PTR "fails"[rip]
	test	ebx, ebx
	jne	.L135
	lea	rcx, .LC25[rip]
	call	"puts"
	nop
.L25:
	vmovaps	xmm6, XMMWORD PTR 192[rsp]
	mov	eax, ebx
	vmovaps	xmm7, XMMWORD PTR 208[rsp]
	add	rsp, 232
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	ret
.L42:
	cmp	edi, 1
	je	.L47
	mov	eax, DWORD PTR "fails"[rip]
	cmp	eax, 9
	jg	.L54
	mov	r9d, 32
	mov	r8d, 31
	sub	r9d, edi
	jmp	.L51
.L135:
	mov	edx, ebx
	lea	rcx, .LC24[rip]
	mov	ebx, 1
	call	__mingw_printf
	jmp	.L25
.L123:
	lea	rdi, "a.0"[rip]
	mov	edx, -1831433054
	lea	rsi, 16777216[rdi]
	mov	rcx, rdi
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
	cmp	rcx, rsi
	jne	.L27
	vxorps	xmm7, xmm7, xmm7
	mov	ebp, 1
.L29:
	lea	rdx, 48[rsp]
	mov	ecx, 1
	xor	ebx, ebx
	call	"clock_gettime64"
	vcvtsi2sd	xmm6, xmm7, DWORD PTR 56[rsp]
	vmulsd	xmm6, xmm6, QWORD PTR .LC0[rip]
	mov	rax, rdi
	vcvtsi2sd	xmm0, xmm7, QWORD PTR 48[rsp]
	vaddsd	xmm6, xmm6, xmm0
	.p2align 5
	.p2align 4
	.p2align 3
.L28:
	xor	edx, edx
	add	rax, 4
	popcnt	edx, DWORD PTR -4[rax]
	add	rbx, rdx
	cmp	rax, rsi
	jne	.L28
	lea	rdx, 48[rsp]
	mov	ecx, 1
	call	"clock_gettime64"
	vcvtsi2sd	xmm0, xmm7, DWORD PTR 56[rsp]
	mov	edx, ebp
	mov	r9, rbx
	vmulsd	xmm0, xmm0, QWORD PTR .LC0[rip]
	vcvtsi2sd	xmm1, xmm7, QWORD PTR 48[rsp]
	lea	rcx, .LC1[rip]
	vaddsd	xmm0, xmm0, xmm1
	vsubsd	xmm4, xmm0, xmm6
	vmovsd	QWORD PTR 88[rsp+rbp*8], xmm4
	vmovq	r8, xmm4
	vmovapd	xmm2, xmm4
	add	rbp, 1
	call	__mingw_printf
	cmp	rbp, 6
	jne	.L29
	lea	r9, "cmp_double"[rip]
	mov	r8d, 8
	mov	edx, 5
	xor	ebx, ebx
	lea	rcx, 96[rsp]
	call	"qsort"
	vmovsd	xmm1, QWORD PTR 112[rsp]
	vmulsd	xmm0, xmm1, QWORD PTR .LC3[rip]
	lea	rcx, .LC2[rip]
	vmulsd	xmm0, xmm0, QWORD PTR .LC4[rip]
	vmovsd	xmm2, QWORD PTR 96[rsp]
	vmovsd	xmm3, QWORD PTR 128[rsp]
	vmovq	rdx, xmm1
	vmovq	r8, xmm2
	vmovq	r9, xmm3
	vmovsd	QWORD PTR 32[rsp], xmm0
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
	.align 8
.LC3:
	.long	0
	.long	1104006501
	.align 8
.LC4:
	.long	0
	.long	1049624576
	.align 32
.LC15:
	.long	2147483647
	.long	-2147483648
	.long	-1
	.long	0
	.long	1
	.long	12345
	.long	-12345
	.long	2147483646
	.align 32
.LC20:
	.quad	0
	.quad	1
	.quad	2
	.quad	3
	.align 32
.LC21:
	.quad	7
	.quad	8
	.quad	9
	.quad	2147483647
	.align 32
.LC22:
	.quad	2147483648
	.quad	4611686018427387903
	.quad	4611686018427387904
	.quad	-9223372036854775808
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (GNU) 16.2.0"
	.def	"puts";	.scl	2;	.type	32;	.endef
	.def	"clock_gettime64";	.scl	2;	.type	32;	.endef
	.def	"qsort";	.scl	2;	.type	32;	.endef
