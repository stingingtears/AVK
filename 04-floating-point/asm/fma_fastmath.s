	.file	"fma.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	"mul_add"
	.def	"mul_add";	.scl	2;	.type	32;	.endef
	.seh_proc	"mul_add"
"mul_add":
	.seh_endprologue
	mulss	xmm0, xmm1
	addss	xmm0, xmm2
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC3:
	.ascii "a=%.9g b=%.9g c=%.9g\12\0"
.LC4:
	.ascii "result=%.17g hex=0x%08x\12\0"
.LC5:
	.ascii "expected_exact=-2^-46=%.17g\12\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
	sub	rsp, 72
	.seh_stackalloc	72
	.seh_endprologue
	call	"__main"
	pxor	xmm4, xmm4
	pxor	xmm5, xmm5
	mov	DWORD PTR 52[rsp], 0x3f800001
	mov	DWORD PTR 56[rsp], 0x3f7ffffe
	lea	rcx, .LC3[rip]
	mov	DWORD PTR 60[rsp], 0xbf800000
	movss	xmm2, DWORD PTR 60[rsp]
	movss	xmm1, DWORD PTR 56[rsp]
	movss	xmm0, DWORD PTR 52[rsp]
	call	"mul_add"
	movss	xmm3, DWORD PTR 60[rsp]
	pxor	xmm1, xmm1
	movss	xmm2, DWORD PTR 56[rsp]
	cvtss2sd	xmm1, DWORD PTR 52[rsp]
	movq	rdx, xmm1
	movss	DWORD PTR 44[rsp], xmm0
	cvtss2sd	xmm4, xmm3
	cvtss2sd	xmm5, xmm2
	movapd	xmm3, xmm4
	movapd	xmm2, xmm5
	movq	r8, xmm5
	movq	r9, xmm4
	call	__mingw_printf
	movss	xmm0, DWORD PTR 44[rsp]
	pxor	xmm1, xmm1
	lea	rcx, .LC4[rip]
	cvtss2sd	xmm1, xmm0
	movd	r8d, xmm0
	movq	rdx, xmm1
	call	__mingw_printf
	movsd	xmm1, QWORD PTR .LC6[rip]
	movabs	rdx, 0xbd10000000000000
	lea	rcx, .LC5[rip]
	call	__mingw_printf
	xor	eax, eax
	add	rsp, 72
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC6:
	.long	0
	.long	-1123024896
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (GNU) 16.2.0"
