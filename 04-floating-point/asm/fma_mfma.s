	.file	"fma.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	"mul_add"
	.def	"mul_add";	.scl	2;	.type	32;	.endef
	.seh_proc	"mul_add"
"mul_add":
	.seh_endprologue
	vfmadd132ss	xmm0, xmm2, xmm1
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
	mov	DWORD PTR 52[rsp], 0x3f800001
	lea	rcx, .LC3[rip]
	mov	DWORD PTR 56[rsp], 0x3f7ffffe
	mov	DWORD PTR 60[rsp], 0xbf800000
	vmovss	xmm2, DWORD PTR 60[rsp]
	vmovss	xmm1, DWORD PTR 56[rsp]
	vmovss	xmm0, DWORD PTR 52[rsp]
	call	"mul_add"
	vmovss	xmm3, DWORD PTR 60[rsp]
	vxorps	xmm1, xmm1, xmm1
	vmovss	xmm2, DWORD PTR 56[rsp]
	vmovss	DWORD PTR 44[rsp], xmm0
	vcvtss2sd	xmm1, xmm1, DWORD PTR 52[rsp]
	vmovq	rdx, xmm1
	vcvtss2sd	xmm4, xmm3, xmm3
	vcvtss2sd	xmm5, xmm2, xmm2
	vmovq	r9, xmm4
	vmovq	r8, xmm5
	vmovapd	xmm3, xmm4
	vmovapd	xmm2, xmm5
	vzeroupper
	call	__mingw_printf
	vmovss	xmm0, DWORD PTR 44[rsp]
	lea	rcx, .LC4[rip]
	vcvtss2sd	xmm1, xmm0, xmm0
	vmovd	r8d, xmm0
	vmovq	rdx, xmm1
	call	__mingw_printf
	vmovsd	xmm1, QWORD PTR .LC6[rip]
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
