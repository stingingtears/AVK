	.file	"v4_alpha.c"
	.intel_syntax noprefix
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 0 "C:/Users/serge/OneDrive/\320\224\320\276\320\272\321\203\320\274\320\265\320\275\321\202\321\213/\320\237\321\200\320\276\320\265\320\272\321\202 \320\277\320\276 \321\203\320\274\320\276\320\273\321\207\320\260\320\275\320\270\321\216/05-profiling" "steps/v4_alpha.c"
	.p2align 4
	.def	"step";	.scl	3;	.type	32;	.endef
	.seh_proc	"step"
"step":
.LVL0:
.LFB27:
	.file 1 "steps/v4_alpha.c"
	.loc 1 81 76 view -0
	.cfi_startproc
	.loc 1 81 76 is_stmt 0 view .LVU1
	push	r12
	.seh_pushreg	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	push	rbp
	.seh_pushreg	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	push	rdi
	.seh_pushreg	rdi
	.cfi_def_cfa_offset 32
	.cfi_offset 5, -32
	push	rsi
	.seh_pushreg	rsi
	.cfi_def_cfa_offset 40
	.cfi_offset 4, -40
	push	rbx
	.seh_pushreg	rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	.seh_endprologue
	.loc 1 82 5 is_stmt 1 view .LVU2
.LBB5:
	.loc 1 82 10 view .LVU3
.LVL1:
	.loc 1 82 23 discriminator 2 view .LVU4
	.loc 1 82 27 is_stmt 0 discriminator 2 view .LVU5
	lea	r12d, -1[r9]
.LBE5:
	.loc 1 81 76 view .LVU6
	mov	r10, rcx
.LBB11:
	.loc 1 82 23 discriminator 2 view .LVU7
	cmp	r12d, 1
	jle	.L1
.LBB6:
.LBB7:
	.loc 1 84 36 view .LVU8
	mov	r9d, r9d
	.loc 1 84 36 view .LVU9
	movss	xmm4, DWORD PTR .LC0[rip]
.LBE7:
.LBE6:
	.loc 1 82 14 view .LVU10
	mov	ebp, 1
	mov	esi, r12d
	lea	rdi, 0[0+r9*4]
	sal	r9, 3
.LVL2:
	.loc 1 82 14 view .LVU11
	lea	rbx, [r8+r9]
	lea	r11, [rdx+rdi]
	add	r9, r10
	lea	rcx, [r8+rdi]
.LVL3:
	.loc 1 82 14 view .LVU12
	lea	rdx, [r10+rdi]
.LVL4:
	.p2align 4
	.p2align 3
.L3:
.LBB9:
	.loc 1 83 27 is_stmt 1 discriminator 2 view .LVU13
.LBE9:
.LBE11:
	.loc 1 81 76 is_stmt 0 view .LVU14
	mov	eax, 1
.LVL5:
	.p2align 4
	.p2align 3
.L4:
.LBB12:
.LBB10:
.LBB8:
	.loc 1 84 13 is_stmt 1 view .LVU15
	.loc 1 86 13 view .LVU16
	.loc 1 86 19 is_stmt 0 view .LVU17
	movss	xmm1, DWORD PTR [rcx+rax*4]
.LVL6:
	.loc 1 87 13 is_stmt 1 view .LVU18
	.loc 1 88 13 view .LVU19
	.loc 1 89 13 view .LVU20
	.loc 1 90 13 view .LVU21
	.loc 1 92 13 view .LVU22
	.loc 1 93 13 view .LVU23
	.loc 1 94 13 view .LVU24
	.loc 1 95 13 view .LVU25
	.loc 1 96 13 view .LVU26
	.loc 1 92 35 is_stmt 0 view .LVU27
	movss	xmm0, DWORD PTR -4[rcx+rax*4]
	.loc 1 96 19 view .LVU28
	movss	xmm2, DWORD PTR [rdx+rax*4]
.LVL7:
	.loc 1 98 13 is_stmt 1 view .LVU29
	.loc 1 99 36 is_stmt 0 view .LVU30
	movss	xmm3, DWORD PTR -4[rdx+rax*4]
	.loc 1 92 35 view .LVU31
	addss	xmm0, xmm1
	.loc 1 100 36 view .LVU32
	movss	xmm5, DWORD PTR 4[rdx+rax*4]
	.loc 1 99 36 view .LVU33
	subss	xmm3, xmm2
	.loc 1 100 36 view .LVU34
	subss	xmm5, xmm2
	.loc 1 92 19 view .LVU35
	mulss	xmm0, xmm4
	.loc 1 99 22 view .LVU36
	mulss	xmm0, xmm3
	.loc 1 93 35 view .LVU37
	movss	xmm3, DWORD PTR 4[rcx+rax*4]
	addss	xmm3, xmm1
	.loc 1 93 19 view .LVU38
	mulss	xmm3, xmm4
	.loc 1 99 17 view .LVU39
	addss	xmm0, xmm2
	.loc 1 100 22 view .LVU40
	mulss	xmm3, xmm5
	.loc 1 101 44 view .LVU41
	movss	xmm5, DWORD PTR [r10+rax*4]
	subss	xmm5, xmm2
	.loc 1 100 17 view .LVU42
	addss	xmm0, xmm3
	.loc 1 94 35 view .LVU43
	movss	xmm3, DWORD PTR [r8+rax*4]
	addss	xmm3, xmm1
	.loc 1 95 35 view .LVU44
	addss	xmm1, DWORD PTR [rbx+rax*4]
.LVL8:
	.loc 1 94 19 view .LVU45
	mulss	xmm3, xmm4
	.loc 1 95 19 view .LVU46
	mulss	xmm1, xmm4
	.loc 1 101 22 view .LVU47
	mulss	xmm3, xmm5
	.loc 1 101 17 view .LVU48
	addss	xmm0, xmm3
	.loc 1 102 44 view .LVU49
	movss	xmm3, DWORD PTR [r9+rax*4]
	subss	xmm3, xmm2
	.loc 1 102 22 view .LVU50
	mulss	xmm1, xmm3
	.loc 1 102 17 view .LVU51
	addss	xmm0, xmm1
	.loc 1 98 21 view .LVU52
	movss	DWORD PTR [r11+rax*4], xmm0
.LVL9:
	.loc 1 98 21 view .LVU53
.LBE8:
	.loc 1 83 37 is_stmt 1 discriminator 1 view .LVU54
	.loc 1 83 27 discriminator 2 view .LVU55
	add	rax, 1
.LVL10:
	.loc 1 83 27 is_stmt 0 discriminator 2 view .LVU56
	cmp	rsi, rax
	jne	.L4
.LBE10:
	.loc 1 82 33 is_stmt 1 discriminator 1 view .LVU57
	add	ebp, 1
.LVL11:
	.loc 1 82 23 discriminator 2 view .LVU58
	add	rcx, rdi
	add	r8, rdi
	add	rbx, rdi
	add	rdx, rdi
	add	r10, rdi
	add	r9, rdi
	add	r11, rdi
	cmp	ebp, r12d
	jne	.L3
.LVL12:
.L1:
	.loc 1 82 23 is_stmt 0 discriminator 2 view .LVU59
.LBE12:
	.loc 1 105 1 view .LVU60
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 40
	pop	rsi
	.cfi_restore 4
	.cfi_def_cfa_offset 32
	pop	rdi
	.cfi_restore 5
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_restore 12
	.cfi_def_cfa_offset 8
.LVL13:
	.loc 1 105 1 view .LVU61
	ret
	.cfi_endproc
.LFE27:
	.seh_endproc
	.p2align 4
	.def	"total_heat";	.scl	3;	.type	32;	.endef
	.seh_proc	"total_heat"
"total_heat":
.LVL14:
.LFB28:
	.loc 1 109 49 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 109 49 is_stmt 0 view .LVU63
	.seh_endprologue
	.loc 1 110 5 is_stmt 1 view .LVU64
	.loc 1 112 5 view .LVU65
.LBB13:
	.loc 1 112 10 view .LVU66
.LVL15:
	.loc 1 112 23 discriminator 2 view .LVU67
	.loc 1 112 27 is_stmt 0 discriminator 2 view .LVU68
	lea	r8d, -1[rdx]
.LBE13:
	.loc 1 109 49 view .LVU69
	mov	rax, rcx
.LBB17:
	.loc 1 112 23 discriminator 2 view .LVU70
	cmp	r8d, 1
	jle	.L11
.LBB14:
	.loc 1 114 44 view .LVU71
	mov	edx, edx
	.loc 1 114 44 view .LVU72
	mov	r11d, r8d
.LBE14:
.LBE17:
	.loc 1 110 12 view .LVU73
	pxor	xmm0, xmm0
.LBB18:
.LBB15:
	.loc 1 114 44 view .LVU74
	mov	r9d, 1
	lea	rcx, 0[0+rdx*4]
.LVL16:
	.loc 1 114 44 view .LVU75
	lea	r10, 4[rax+rcx]
.LVL17:
	.p2align 4
	.p2align 3
.L9:
	.loc 1 113 27 is_stmt 1 discriminator 2 view .LVU76
.LBE15:
.LBE18:
	.loc 1 109 49 is_stmt 0 view .LVU77
	mov	rdx, r10
.LBB19:
.LBB16:
	.loc 1 113 18 view .LVU78
	mov	eax, 1
.LVL18:
	.loc 1 113 18 view .LVU79
	.p2align 5
	.p2align 4
	.p2align 3
.L10:
.LVL19:
	.loc 1 114 13 is_stmt 1 view .LVU80
	.loc 1 114 22 is_stmt 0 view .LVU81
	pxor	xmm1, xmm1
	.loc 1 113 37 discriminator 1 view .LVU82
	add	eax, 1
.LVL20:
	.loc 1 114 22 view .LVU83
	cvtss2sd	xmm1, DWORD PTR [rdx]
	.loc 1 113 27 discriminator 2 view .LVU84
	add	rdx, rcx
	.loc 1 114 19 view .LVU85
	addsd	xmm0, xmm1
.LVL21:
	.loc 1 113 37 is_stmt 1 discriminator 1 view .LVU86
	.loc 1 113 27 discriminator 2 view .LVU87
	cmp	eax, r8d
	jne	.L10
.LBE16:
	.loc 1 112 33 discriminator 1 view .LVU88
.LVL22:
	.loc 1 112 23 discriminator 2 view .LVU89
	add	r9, 1
.LVL23:
	.loc 1 112 23 is_stmt 0 discriminator 2 view .LVU90
	add	r10, 4
	cmp	r9, r11
	jne	.L9
.LBE19:
	.loc 1 117 1 view .LVU91
	ret
.LVL24:
.L11:
	.loc 1 110 12 view .LVU92
	pxor	xmm0, xmm0
	.loc 1 116 5 is_stmt 1 view .LVU93
	.loc 1 117 1 is_stmt 0 view .LVU94
	ret
	.cfi_endproc
.LFE28:
	.seh_endproc
	.p2align 4
	.def	"max_temp";	.scl	3;	.type	32;	.endef
	.seh_proc	"max_temp"
"max_temp":
.LVL25:
.LFB29:
	.loc 1 121 46 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 121 46 is_stmt 0 view .LVU96
	.seh_endprologue
	.loc 1 122 5 is_stmt 1 view .LVU97
	.loc 1 124 5 view .LVU98
.LBB20:
	.loc 1 124 10 view .LVU99
.LVL26:
	.loc 1 124 23 discriminator 2 view .LVU100
	.loc 1 124 27 is_stmt 0 discriminator 2 view .LVU101
	lea	r8d, -1[rdx]
.LBE20:
	.loc 1 121 46 view .LVU102
	mov	rax, rcx
.LBB27:
	.loc 1 124 23 discriminator 2 view .LVU103
	cmp	r8d, 1
	jle	.L17
.LBB21:
.LBB22:
	.loc 1 126 37 view .LVU104
	mov	edx, edx
	.loc 1 126 37 view .LVU105
	mov	r11d, r8d
.LBE22:
.LBE21:
.LBE27:
	.loc 1 122 11 view .LVU106
	pxor	xmm0, xmm0
.LBB28:
.LBB25:
.LBB23:
	.loc 1 126 37 view .LVU107
	mov	r9d, 1
	lea	rcx, 0[0+rdx*4]
.LVL27:
	.loc 1 126 37 view .LVU108
	lea	r10, 4[rax+rcx]
.LVL28:
	.p2align 4
	.p2align 3
.L15:
	.loc 1 126 37 view .LVU109
.LBE23:
	.loc 1 125 27 is_stmt 1 discriminator 2 view .LVU110
.LBE25:
.LBE28:
	.loc 1 121 46 is_stmt 0 view .LVU111
	mov	rdx, r10
.LBB29:
.LBB26:
	.loc 1 125 18 view .LVU112
	mov	eax, 1
.LVL29:
	.loc 1 125 18 view .LVU113
	.p2align 5
	.p2align 4
	.p2align 3
.L16:
.LVL30:
.LBB24:
	.loc 1 126 13 is_stmt 1 view .LVU114
	.loc 1 126 19 is_stmt 0 view .LVU115
	movss	xmm1, DWORD PTR [rdx]
.LVL31:
	.loc 1 127 13 is_stmt 1 view .LVU116
.LBE24:
	.loc 1 125 37 is_stmt 0 discriminator 1 view .LVU117
	add	eax, 1
.LVL32:
	.loc 1 125 27 discriminator 2 view .LVU118
	add	rdx, rcx
	maxss	xmm1, xmm0
.LVL33:
	.loc 1 125 27 discriminator 2 view .LVU119
	movaps	xmm0, xmm1
.LVL34:
	.loc 1 125 37 is_stmt 1 discriminator 1 view .LVU120
	.loc 1 125 27 discriminator 2 view .LVU121
	cmp	eax, r8d
	jne	.L16
.LBE26:
	.loc 1 124 33 discriminator 1 view .LVU122
.LVL35:
	.loc 1 124 23 discriminator 2 view .LVU123
	add	r9, 1
.LVL36:
	.loc 1 124 23 is_stmt 0 discriminator 2 view .LVU124
	add	r10, 4
	cmp	r9, r11
	jne	.L15
.LBE29:
	.loc 1 132 1 view .LVU125
	ret
.LVL37:
.L17:
	.loc 1 122 11 view .LVU126
	pxor	xmm0, xmm0
	.loc 1 131 5 is_stmt 1 view .LVU127
	.loc 1 132 1 is_stmt 0 view .LVU128
	ret
	.cfi_endproc
.LFE29:
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC3:
	.ascii "usage: %s [--n N] [--steps S] [--out FILE]\12\0"
	.align 8
.LC4:
	.ascii "  --n N       \321\200\320\260\320\267\320\274\320\265\321\200 \321\201\320\265\321\202\320\272\320\270, %d..%d (\320\277\320\276 \321\203\320\274\320\276\320\273\321\207\320\260\320\275\320\270\321\216 512)\12\0"
	.align 8
.LC5:
	.ascii "  --steps S   \321\207\320\270\321\201\320\273\320\276 \321\210\320\260\320\263\320\276\320\262, %d..%d (\320\277\320\276 \321\203\320\274\320\276\320\273\321\207\320\260\320\275\320\270\321\216 100)\12\0"
	.align 8
.LC6:
	.ascii "  --out FILE  \320\267\320\260\320\277\320\270\321\201\320\260\321\202\321\214 \321\200\320\265\320\267\321\203\320\273\321\214\321\202\320\260\321\202 \320\262 \321\204\320\260\320\271\320\273\12\0"
	.align 8
.LC7:
	.ascii "  -h, --help  \320\277\320\276\320\272\320\260\320\267\320\260\321\202\321\214 \321\215\321\202\321\203 \321\201\320\277\321\200\320\260\320\262\320\272\321\203\12\0"
	.text
	.p2align 4
	.def	"usage";	.scl	3;	.type	32;	.endef
	.seh_proc	"usage"
"usage":
.LVL38:
.LFB32:
	.loc 1 177 46 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 177 46 is_stmt 0 view .LVU130
	push	rbx
	.seh_pushreg	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	sub	rsp, 32
	.seh_stackalloc	32
	.cfi_def_cfa_offset 48
	.seh_endprologue
	.loc 1 178 5 is_stmt 1 view .LVU131
	.loc 1 177 46 is_stmt 0 view .LVU132
	mov	rbx, rcx
	mov	r8, rdx
	.loc 1 178 5 view .LVU133
	lea	rdx, .LC3[rip]
.LVL39:
	.loc 1 178 5 view .LVU134
	call	__mingw_fprintf
.LVL40:
	.loc 1 179 5 is_stmt 1 view .LVU135
	mov	rcx, rbx
	mov	r9d, 4096
	mov	r8d, 8
	lea	rdx, .LC4[rip]
	call	__mingw_fprintf
.LVL41:
	.loc 1 181 5 view .LVU136
	mov	rcx, rbx
	mov	r9d, 100000
	mov	r8d, 10
	lea	rdx, .LC5[rip]
	call	__mingw_fprintf
.LVL42:
	.loc 1 183 5 view .LVU137
	mov	r9, rbx
	mov	r8d, 62
	mov	edx, 1
	lea	rcx, .LC6[rip]
	call	"fwrite"
.LVL43:
	.loc 1 184 5 view .LVU138
	mov	r9, rbx
	mov	r8d, 53
	mov	edx, 1
	lea	rcx, .LC7[rip]
	.loc 1 185 1 is_stmt 0 view .LVU139
	add	rsp, 32
	.cfi_def_cfa_offset 16
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 8
.LVL44:
	.loc 1 184 5 view .LVU140
	jmp	"fwrite"
.LVL45:
	.loc 1 184 5 view .LVU141
	.cfi_endproc
.LFE32:
	.seh_endproc
	.p2align 4
	.def	"parse_int";	.scl	3;	.type	32;	.endef
	.seh_proc	"parse_int"
"parse_int":
.LVL46:
.LFB33:
	.loc 1 187 52 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 187 52 is_stmt 0 view .LVU143
	push	rbp
	.seh_pushreg	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	push	rdi
	.seh_pushreg	rdi
	.cfi_def_cfa_offset 24
	.cfi_offset 5, -24
	push	rsi
	.seh_pushreg	rsi
	.cfi_def_cfa_offset 32
	.cfi_offset 4, -32
	push	rbx
	.seh_pushreg	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 56
	.seh_stackalloc	56
	.cfi_def_cfa_offset 96
	.seh_endprologue
	.loc 1 188 5 is_stmt 1 view .LVU144
	.loc 1 189 5 is_stmt 0 view .LVU145
	mov	rdi, QWORD PTR __imp__errno[rip]
	.loc 1 188 11 view .LVU146
	mov	QWORD PTR 40[rsp], 0
	.loc 1 189 5 is_stmt 1 view .LVU147
	.loc 1 187 52 is_stmt 0 view .LVU148
	mov	rbx, rcx
	mov	rsi, rdx
	.loc 1 189 5 view .LVU149
	call	rdi
.LVL47:
	.loc 1 190 14 view .LVU150
	lea	rdx, 40[rsp]
	mov	r8d, 10
	mov	rcx, rbx
	.loc 1 189 11 discriminator 1 view .LVU151
	mov	DWORD PTR [rax], 0
	.loc 1 190 5 is_stmt 1 view .LVU152
	.loc 1 190 14 is_stmt 0 view .LVU153
	call	"strtol"
.LVL48:
	mov	ebp, eax
.LVL49:
	.loc 1 192 5 is_stmt 1 view .LVU154
	.loc 1 192 9 is_stmt 0 view .LVU155
	call	rdi
.LVL50:
	.loc 1 192 9 discriminator 1 view .LVU156
	mov	eax, DWORD PTR [rax]
	.loc 1 192 35 discriminator 1 view .LVU157
	test	eax, eax
	jne	.L23
	.loc 1 192 27 discriminator 2 view .LVU158
	mov	rdx, QWORD PTR 40[rsp]
	.loc 1 192 20 discriminator 2 view .LVU159
	cmp	rdx, rbx
	je	.L23
	.loc 1 192 35 discriminator 3 view .LVU160
	cmp	BYTE PTR [rdx], 0
	jne	.L23
	.loc 1 194 5 is_stmt 1 view .LVU161
	.loc 1 194 12 is_stmt 0 view .LVU162
	mov	DWORD PTR [rsi], ebp
	.loc 1 195 5 is_stmt 1 view .LVU163
.L20:
	.loc 1 196 1 is_stmt 0 view .LVU164
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 32
.LVL51:
	.loc 1 196 1 view .LVU165
	pop	rsi
	.cfi_restore 4
	.cfi_def_cfa_offset 24
.LVL52:
	.loc 1 196 1 view .LVU166
	pop	rdi
	.cfi_restore 5
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 8
.LVL53:
	.loc 1 196 1 view .LVU167
	ret
.LVL54:
	.p2align 4,,10
	.p2align 3
.L23:
	.cfi_restore_state
	.loc 1 193 16 view .LVU168
	mov	eax, -1
	jmp	.L20
	.cfi_endproc
.LFE33:
	.seh_endproc
	.p2align 4
	.def	"temperature_hist";	.scl	3;	.type	32;	.endef
	.seh_proc	"temperature_hist"
"temperature_hist":
.LVL55:
.LFB30:
	.loc 1 136 64 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 136 64 is_stmt 0 view .LVU170
	push	rdi
	.seh_pushreg	rdi
	.cfi_def_cfa_offset 16
	.cfi_offset 5, -16
	push	rsi
	.seh_pushreg	rsi
	.cfi_def_cfa_offset 24
	.cfi_offset 4, -24
	push	rbx
	.seh_pushreg	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	sub	rsp, 16
	.seh_stackalloc	16
	.cfi_def_cfa_offset 48
	movaps	XMMWORD PTR [rsp], xmm6
	.seh_savexmm	xmm6, 0
	.cfi_offset 23, -48
	.seh_endprologue
	.loc 1 137 5 is_stmt 1 view .LVU171
	pxor	xmm0, xmm0
.LBB30:
	.loc 1 139 27 is_stmt 0 discriminator 2 view .LVU172
	lea	r10d, -1[rdx]
.LBE30:
	.loc 1 137 5 view .LVU173
	movups	XMMWORD PTR [r8], xmm0
	movups	XMMWORD PTR 16[r8], xmm0
	movups	XMMWORD PTR 32[r8], xmm0
	movups	XMMWORD PTR 48[r8], xmm0
	movups	XMMWORD PTR 64[r8], xmm0
	.loc 1 139 5 is_stmt 1 view .LVU174
.LBB38:
	.loc 1 139 10 view .LVU175
.LVL56:
	.loc 1 139 23 discriminator 2 view .LVU176
	cmp	r10d, 1
	jle	.L24
.LBB31:
.LBB32:
	.loc 1 141 37 is_stmt 0 view .LVU177
	mov	edx, edx
	.loc 1 141 37 view .LVU178
	movss	xmm1, DWORD PTR .LC8[rip]
	.loc 1 145 21 view .LVU179
	movss	xmm2, DWORD PTR .LC9[rip]
	mov	esi, r10d
	lea	r9, 0[0+rdx*4]
	.loc 1 146 21 view .LVU180
	movss	xmm3, DWORD PTR .LC10[rip]
	.loc 1 147 21 view .LVU181
	movss	xmm4, DWORD PTR .LC11[rip]
	.loc 1 141 37 view .LVU182
	mov	r11d, 1
	.loc 1 148 21 view .LVU183
	movss	xmm5, DWORD PTR .LC12[rip]
	lea	rbx, 4[rcx+r9]
.LVL57:
	.p2align 4
	.p2align 3
.L26:
	.loc 1 148 21 view .LVU184
.LBE32:
	.loc 1 140 27 is_stmt 1 discriminator 2 view .LVU185
.LBE31:
.LBE38:
	.loc 1 136 64 is_stmt 0 view .LVU186
	mov	rcx, rbx
.LBB39:
.LBB36:
	.loc 1 140 18 view .LVU187
	mov	edx, 1
.LVL58:
	.p2align 4
	.p2align 3
.L64:
.LBB33:
	.loc 1 141 13 is_stmt 1 view .LVU188
	.loc 1 141 19 is_stmt 0 view .LVU189
	movss	xmm0, DWORD PTR [rcx]
.LVL59:
	.loc 1 142 13 is_stmt 1 view .LVU190
	.loc 1 144 13 view .LVU191
	.loc 1 144 16 is_stmt 0 view .LVU192
	mov	rax, r8
	comiss	xmm1, xmm0
	ja	.L27
.LVL60:
	.loc 1 145 18 is_stmt 1 view .LVU193
	.loc 1 145 21 is_stmt 0 view .LVU194
	comiss	xmm2, xmm0
	.loc 1 165 17 view .LVU195
	lea	rax, 4[r8]
.LVL61:
	.loc 1 145 21 view .LVU196
	ja	.L27
	.loc 1 146 18 is_stmt 1 view .LVU197
	.loc 1 146 21 is_stmt 0 view .LVU198
	comiss	xmm3, xmm0
	.loc 1 165 17 view .LVU199
	lea	rax, 8[r8]
	.loc 1 146 21 view .LVU200
	ja	.L27
	.loc 1 147 18 is_stmt 1 view .LVU201
	.loc 1 147 21 is_stmt 0 view .LVU202
	comiss	xmm4, xmm0
	.loc 1 165 17 view .LVU203
	lea	rax, 12[r8]
	.loc 1 147 21 view .LVU204
	ja	.L27
	.loc 1 148 18 is_stmt 1 view .LVU205
	.loc 1 148 21 is_stmt 0 view .LVU206
	comiss	xmm5, xmm0
	.loc 1 165 17 view .LVU207
	lea	rax, 16[r8]
	.loc 1 148 21 view .LVU208
	ja	.L27
	.loc 1 149 18 is_stmt 1 view .LVU209
	.loc 1 149 21 is_stmt 0 view .LVU210
	movss	xmm6, DWORD PTR .LC13[rip]
	.loc 1 165 17 view .LVU211
	lea	rax, 20[r8]
	.loc 1 149 21 view .LVU212
	comiss	xmm6, xmm0
	ja	.L27
	.loc 1 150 18 is_stmt 1 view .LVU213
	.loc 1 150 21 is_stmt 0 view .LVU214
	movss	xmm6, DWORD PTR .LC14[rip]
	.loc 1 165 17 view .LVU215
	lea	rax, 24[r8]
	.loc 1 150 21 view .LVU216
	comiss	xmm6, xmm0
	ja	.L27
	.loc 1 151 18 is_stmt 1 view .LVU217
	.loc 1 151 21 is_stmt 0 view .LVU218
	movss	xmm6, DWORD PTR .LC15[rip]
	.loc 1 165 17 view .LVU219
	lea	rax, 28[r8]
	.loc 1 151 21 view .LVU220
	comiss	xmm6, xmm0
	jbe	.L85
	.p2align 4
	.p2align 3
.L27:
	.loc 1 165 13 is_stmt 1 view .LVU221
.LBE33:
	.loc 1 140 37 is_stmt 0 discriminator 1 view .LVU222
	add	edx, 1
.LVL62:
.LBB34:
	.loc 1 165 20 view .LVU223
	add	DWORD PTR [rax], 1
.LBE34:
	.loc 1 140 37 is_stmt 1 discriminator 1 view .LVU224
.LVL63:
	.loc 1 140 27 discriminator 2 view .LVU225
	add	rcx, r9
	cmp	edx, r10d
	jne	.L64
.LBE36:
	.loc 1 139 33 discriminator 1 view .LVU226
.LVL64:
	.loc 1 139 23 discriminator 2 view .LVU227
	add	r11, 1
.LVL65:
	.loc 1 139 23 is_stmt 0 discriminator 2 view .LVU228
	add	rbx, 4
	cmp	rsi, r11
	jne	.L26
.LVL66:
.L24:
	.loc 1 139 23 discriminator 2 view .LVU229
.LBE39:
	.loc 1 168 1 view .LVU230
	movaps	xmm6, XMMWORD PTR [rsp]
	add	rsp, 16
	.cfi_remember_state
	.cfi_restore 23
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 24
	pop	rsi
	.cfi_restore 4
	.cfi_def_cfa_offset 16
	pop	rdi
	.cfi_restore 5
	.cfi_def_cfa_offset 8
	ret
.LVL67:
.L85:
	.cfi_restore_state
.LBB40:
.LBB37:
.LBB35:
	.loc 1 152 18 is_stmt 1 view .LVU231
	.loc 1 152 21 is_stmt 0 view .LVU232
	movss	xmm6, DWORD PTR .LC16[rip]
	.loc 1 165 17 view .LVU233
	lea	rax, 32[r8]
	.loc 1 152 21 view .LVU234
	comiss	xmm6, xmm0
	ja	.L27
	.loc 1 153 18 is_stmt 1 view .LVU235
	.loc 1 153 21 is_stmt 0 view .LVU236
	movss	xmm6, DWORD PTR .LC17[rip]
	.loc 1 165 17 view .LVU237
	lea	rax, 36[r8]
	.loc 1 153 21 view .LVU238
	comiss	xmm6, xmm0
	ja	.L27
	.loc 1 154 18 is_stmt 1 view .LVU239
	.loc 1 154 21 is_stmt 0 view .LVU240
	movss	xmm6, DWORD PTR .LC18[rip]
	.loc 1 165 17 view .LVU241
	lea	rax, 40[r8]
	.loc 1 154 21 view .LVU242
	comiss	xmm6, xmm0
	ja	.L27
	.loc 1 155 18 is_stmt 1 view .LVU243
	.loc 1 155 21 is_stmt 0 view .LVU244
	movss	xmm6, DWORD PTR .LC19[rip]
	.loc 1 165 17 view .LVU245
	lea	rax, 44[r8]
	.loc 1 155 21 view .LVU246
	comiss	xmm6, xmm0
	ja	.L27
	.loc 1 156 18 is_stmt 1 view .LVU247
	.loc 1 156 21 is_stmt 0 view .LVU248
	movss	xmm6, DWORD PTR .LC20[rip]
	.loc 1 165 17 view .LVU249
	lea	rax, 48[r8]
	.loc 1 156 21 view .LVU250
	comiss	xmm6, xmm0
	ja	.L27
	.loc 1 157 18 is_stmt 1 view .LVU251
	.loc 1 157 21 is_stmt 0 view .LVU252
	movss	xmm6, DWORD PTR .LC21[rip]
	.loc 1 165 17 view .LVU253
	lea	rax, 52[r8]
	.loc 1 157 21 view .LVU254
	comiss	xmm6, xmm0
	ja	.L27
	.loc 1 158 18 is_stmt 1 view .LVU255
	.loc 1 158 21 is_stmt 0 view .LVU256
	movss	xmm6, DWORD PTR .LC22[rip]
	.loc 1 165 17 view .LVU257
	lea	rax, 56[r8]
	.loc 1 158 21 view .LVU258
	comiss	xmm6, xmm0
	ja	.L27
	.loc 1 159 18 is_stmt 1 view .LVU259
	.loc 1 159 21 is_stmt 0 view .LVU260
	movss	xmm6, DWORD PTR .LC23[rip]
	.loc 1 165 17 view .LVU261
	lea	rax, 60[r8]
	.loc 1 159 21 view .LVU262
	comiss	xmm6, xmm0
	ja	.L27
	.loc 1 160 18 is_stmt 1 view .LVU263
	.loc 1 160 21 is_stmt 0 view .LVU264
	movss	xmm6, DWORD PTR .LC24[rip]
	.loc 1 165 17 view .LVU265
	lea	rax, 64[r8]
	.loc 1 160 21 view .LVU266
	comiss	xmm6, xmm0
	ja	.L27
	.loc 1 161 18 is_stmt 1 view .LVU267
	.loc 1 161 21 is_stmt 0 view .LVU268
	movss	xmm6, DWORD PTR .LC25[rip]
	.loc 1 165 17 view .LVU269
	lea	rax, 68[r8]
	.loc 1 161 21 view .LVU270
	comiss	xmm6, xmm0
	ja	.L27
	.loc 1 162 18 is_stmt 1 view .LVU271
	.loc 1 165 17 is_stmt 0 view .LVU272
	movss	xmm6, DWORD PTR .LC26[rip]
	lea	rdi, 76[r8]
	lea	rax, 72[r8]
	comiss	xmm6, xmm0
	cmovbe	rax, rdi
	jmp	.L27
.LBE35:
.LBE37:
.LBE40:
	.cfi_endproc
.LFE30:
	.seh_endproc
	.section .rdata,"dr"
.LC31:
	.ascii "--n\0"
.LC32:
	.ascii "--steps\0"
.LC33:
	.ascii "--out\0"
.LC34:
	.ascii "-h\0"
.LC35:
	.ascii "--help\0"
	.align 8
.LC36:
	.ascii "\320\275\320\265 \321\205\320\262\320\260\321\202\320\270\320\273\320\276 \320\277\320\260\320\274\321\217\321\202\320\270 \320\275\320\260 \321\201\320\265\321\202\320\272\321\203 %d x %d\12\0"
.LC40:
	.ascii "w\0"
	.align 8
.LC41:
	.ascii "\320\275\320\265 \321\203\320\264\320\260\320\273\320\276\321\201\321\214 \320\276\321\202\320\272\321\200\321\213\321\202\321\214 %s: %s\12\0"
.LC42:
	.ascii "n=%d steps=%d seed=%u\12\0"
	.align 8
.LC43:
	.ascii "# step total_heat max_temp hist0..hist19\12\0"
.LC44:
	.ascii "%d %.6f %.6f\0"
.LC45:
	.ascii " %d\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
.LVL68:
.LFB35:
	.loc 1 225 33 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 225 33 is_stmt 0 view .LVU274
	push	r15
	.seh_pushreg	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.seh_pushreg	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.seh_pushreg	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.seh_pushreg	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.seh_pushreg	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rdi
	.seh_pushreg	rdi
	.cfi_def_cfa_offset 56
	.cfi_offset 5, -56
	push	rsi
	.seh_pushreg	rsi
	.cfi_def_cfa_offset 64
	.cfi_offset 4, -64
	push	rbx
	.seh_pushreg	rbx
	.cfi_def_cfa_offset 72
	.cfi_offset 3, -72
	sub	rsp, 248
	.seh_stackalloc	248
	.cfi_def_cfa_offset 320
	movaps	XMMWORD PTR 192[rsp], xmm6
	.seh_savexmm	xmm6, 192
	movaps	XMMWORD PTR 208[rsp], xmm7
	.seh_savexmm	xmm7, 208
	movaps	XMMWORD PTR 224[rsp], xmm8
	.seh_savexmm	xmm8, 224
	.cfi_offset 23, -128
	.cfi_offset 24, -112
	.cfi_offset 25, -96
	.seh_endprologue
	.loc 1 225 33 view .LVU275
	mov	r13d, ecx
	mov	r12, rdx
	call	"__main"
.LVL69:
	.loc 1 226 5 is_stmt 1 view .LVU276
	.loc 1 226 9 is_stmt 0 view .LVU277
	mov	DWORD PTR 88[rsp], 512
	.loc 1 227 5 is_stmt 1 view .LVU278
	.loc 1 227 9 is_stmt 0 view .LVU279
	mov	DWORD PTR 92[rsp], 100
	.loc 1 228 5 is_stmt 1 view .LVU280
.LVL70:
	.loc 1 230 5 view .LVU281
.LBB59:
.LBI59:
	.loc 1 199 12 view .LVU282
.LBB60:
	.loc 1 201 5 view .LVU283
.LBB61:
	.loc 1 201 10 view .LVU284
	.loc 1 201 23 discriminator 2 view .LVU285
	cmp	r13d, 1
	jle	.L87
	lea	r14d, -2[r13]
	lea	rsi, 8[r12]
	mov	ebx, 2
.LBE61:
.LBE60:
.LBE59:
	.loc 1 228 17 is_stmt 0 view .LVU286
	xor	edi, edi
	and	r14d, -2
	add	r14d, 4
	jmp	.L96
.LVL71:
	.p2align 4,,10
	.p2align 3
.L135:
.LBB70:
.LBB65:
.LBB62:
	.loc 1 203 13 is_stmt 1 view .LVU287
	.loc 1 203 16 is_stmt 0 view .LVU288
	cmp	r13d, ebx
	je	.L89
	.loc 1 203 46 discriminator 1 view .LVU289
	mov	eax, ebx
	.loc 1 203 32 discriminator 1 view .LVU290
	lea	rdx, 88[rsp]
.LVL72:
	.loc 1 203 32 discriminator 1 view .LVU291
	mov	rcx, QWORD PTR [r12+rax*8]
	call	"parse_int"
.LVL73:
	.loc 1 203 29 discriminator 2 view .LVU292
	test	eax, eax
	jne	.L89
.L93:
	.loc 1 201 32 is_stmt 1 discriminator 1 view .LVU293
.LVL74:
	.loc 1 201 23 discriminator 2 view .LVU294
	add	ebx, 2
.LVL75:
	.loc 1 201 23 is_stmt 0 discriminator 2 view .LVU295
	add	rsi, 16
	cmp	ebx, r14d
	je	.L134
.LVL76:
.L96:
	.loc 1 202 9 is_stmt 1 view .LVU296
	.loc 1 202 14 is_stmt 0 view .LVU297
	mov	rbp, QWORD PTR [rsi]
	lea	rdx, .LC31[rip]
	mov	rcx, rbp
	call	"strcmp"
.LVL77:
	.loc 1 202 12 discriminator 1 view .LVU298
	test	eax, eax
	je	.L135
	.loc 1 205 16 is_stmt 1 view .LVU299
	.loc 1 205 21 is_stmt 0 view .LVU300
	lea	rdx, .LC32[rip]
	mov	rcx, rbp
	call	"strcmp"
.LVL78:
	.loc 1 205 19 discriminator 1 view .LVU301
	test	eax, eax
	jne	.L91
	.loc 1 206 13 is_stmt 1 view .LVU302
.LVL79:
	.loc 1 206 16 is_stmt 0 view .LVU303
	cmp	r13d, ebx
	je	.L89
	.loc 1 206 46 discriminator 1 view .LVU304
	mov	eax, ebx
	.loc 1 206 32 discriminator 1 view .LVU305
	lea	rdx, 92[rsp]
.LVL80:
	.loc 1 206 32 discriminator 1 view .LVU306
	mov	rcx, QWORD PTR [r12+rax*8]
	call	"parse_int"
.LVL81:
	.loc 1 206 29 discriminator 2 view .LVU307
	test	eax, eax
	je	.L93
.LVL82:
	.p2align 4
	.p2align 3
.L89:
	.loc 1 206 29 discriminator 2 view .LVU308
.LBE62:
.LBE65:
.LBE70:
	.loc 1 233 5 is_stmt 1 view .LVU309
	.loc 1 234 9 view .LVU310
	mov	rbx, QWORD PTR [r12]
	mov	ecx, 2
	call	[QWORD PTR __imp___acrt_iob_func[rip]]
.LVL83:
	.loc 1 234 9 is_stmt 0 discriminator 1 view .LVU311
	mov	rcx, rax
	mov	rdx, rbx
	call	"usage"
.LVL84:
	.loc 1 235 9 is_stmt 1 view .LVU312
	.loc 1 235 16 is_stmt 0 view .LVU313
	mov	eax, 2
.LVL85:
.L86:
	.loc 1 292 1 view .LVU314
	movaps	xmm6, XMMWORD PTR 192[rsp]
	movaps	xmm7, XMMWORD PTR 208[rsp]
	movaps	xmm8, XMMWORD PTR 224[rsp]
	add	rsp, 248
	.cfi_remember_state
	.cfi_restore 25
	.cfi_restore 24
	.cfi_restore 23
	.cfi_def_cfa_offset 72
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 64
	pop	rsi
	.cfi_restore 4
	.cfi_def_cfa_offset 56
	pop	rdi
	.cfi_restore 5
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_restore 12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_restore 13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_restore 14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_restore 15
	.cfi_def_cfa_offset 8
	ret
.LVL86:
	.p2align 4,,10
	.p2align 3
.L91:
	.cfi_restore_state
.LBB71:
.LBB66:
.LBB63:
	.loc 1 208 16 is_stmt 1 view .LVU315
	.loc 1 208 21 is_stmt 0 view .LVU316
	lea	rdx, .LC33[rip]
	mov	rcx, rbp
	call	"strcmp"
.LVL87:
	.loc 1 208 19 discriminator 1 view .LVU317
	test	eax, eax
	jne	.L92
	.loc 1 209 13 is_stmt 1 view .LVU318
.LVL88:
	.loc 1 209 16 is_stmt 0 view .LVU319
	cmp	r13d, ebx
	je	.L89
	.loc 1 211 13 is_stmt 1 view .LVU320
	.loc 1 211 29 is_stmt 0 view .LVU321
	mov	eax, ebx
	.loc 1 201 23 discriminator 2 view .LVU322
	add	ebx, 2
.LVL89:
	.loc 1 201 23 discriminator 2 view .LVU323
	add	rsi, 16
	.loc 1 211 29 view .LVU324
	mov	rdi, QWORD PTR [r12+rax*8]
.LVL90:
	.loc 1 201 32 is_stmt 1 discriminator 1 view .LVU325
	.loc 1 201 23 discriminator 2 view .LVU326
	cmp	ebx, r14d
	jne	.L96
.L134:
	.loc 1 201 23 is_stmt 0 discriminator 2 view .LVU327
.LBE63:
	.loc 1 220 5 is_stmt 1 view .LVU328
	.loc 1 220 9 is_stmt 0 view .LVU329
	mov	r13d, DWORD PTR 88[rsp]
.LVL91:
	.loc 1 220 20 view .LVU330
	lea	eax, -8[r13]
	.loc 1 220 8 view .LVU331
	cmp	eax, 4088
	ja	.L89
	.loc 1 220 37 discriminator 1 view .LVU332
	mov	r14d, DWORD PTR 92[rsp]
	.loc 1 220 56 discriminator 2 view .LVU333
	lea	eax, -10[r14]
	mov	DWORD PTR 72[rsp], r14d
	cmp	eax, 99990
	ja	.L89
.L97:
.LVL92:
	.loc 1 220 56 discriminator 2 view .LVU334
.LBE66:
.LBE71:
	.loc 1 231 5 is_stmt 1 view .LVU335
	.loc 1 238 5 view .LVU336
	.loc 1 238 20 is_stmt 0 view .LVU337
	mov	ebx, r13d
	.loc 1 239 18 view .LVU338
	mov	edx, 4
	.loc 1 238 12 view .LVU339
	mov	rsi, rbx
	imul	rsi, rbx
.LVL93:
	.loc 1 239 5 is_stmt 1 view .LVU340
	.loc 1 239 18 is_stmt 0 view .LVU341
	mov	rcx, rsi
	call	"calloc"
.LVL94:
	.loc 1 240 19 view .LVU342
	mov	edx, 4
	mov	rcx, rsi
	.loc 1 241 33 view .LVU343
	sal	rsi, 2
.LVL95:
	.loc 1 239 18 view .LVU344
	mov	r12, rax
.LVL96:
	.loc 1 240 5 is_stmt 1 view .LVU345
	.loc 1 240 19 is_stmt 0 view .LVU346
	call	"calloc"
.LVL97:
	.loc 1 241 20 view .LVU347
	mov	rcx, rsi
	.loc 1 240 19 view .LVU348
	mov	rbp, rax
.LVL98:
	.loc 1 241 5 is_stmt 1 view .LVU349
	.loc 1 241 20 is_stmt 0 view .LVU350
	call	"malloc"
.LVL99:
	.loc 1 242 9 view .LVU351
	test	r12, r12
	.loc 1 241 20 view .LVU352
	mov	r15, rax
.LVL100:
	.loc 1 242 5 is_stmt 1 view .LVU353
	.loc 1 242 9 is_stmt 0 view .LVU354
	sete	al
.LVL101:
	.loc 1 242 17 view .LVU355
	test	rbp, rbp
	sete	dl
	.loc 1 242 23 discriminator 1 view .LVU356
	or	al, dl
	jne	.L117
	test	r15, r15
	je	.L117
.LBB72:
.LBB73:
.LBB74:
	.loc 1 67 58 discriminator 3 view .LVU357
	movss	xmm1, DWORD PTR .LC28[rip]
	mov	rcx, r15
	lea	r8, [r15+rsi]
.LBE74:
	.loc 1 65 14 view .LVU358
	mov	eax, 12345
	.loc 1 65 14 view .LVU359
	.p2align 6
	.p2align 4
	.p2align 3
.L103:
.LVL102:
.LBB79:
	.loc 1 67 9 is_stmt 1 view .LVU360
.LBB75:
.LBI75:
	.loc 1 55 17 view .LVU361
.LBB76:
	.loc 1 56 5 view .LVU362
	.loc 1 57 5 view .LVU363
	.loc 1 57 12 is_stmt 0 view .LVU364
	mov	edx, eax
.LBE76:
.LBE75:
	.loc 1 67 58 discriminator 3 view .LVU365
	movaps	xmm0, xmm1
.LBB78:
.LBB77:
	.loc 1 57 12 view .LVU366
	sal	edx, 13
	.loc 1 57 7 view .LVU367
	xor	eax, edx
.LVL103:
	.loc 1 58 5 is_stmt 1 view .LVU368
	.loc 1 58 12 is_stmt 0 view .LVU369
	mov	edx, eax
	shr	edx, 17
	.loc 1 58 7 view .LVU370
	xor	edx, eax
.LVL104:
	.loc 1 59 5 is_stmt 1 view .LVU371
	.loc 1 59 12 is_stmt 0 view .LVU372
	mov	eax, edx
	sal	eax, 5
	.loc 1 59 7 view .LVU373
	xor	eax, edx
	.loc 1 60 5 is_stmt 1 view .LVU374
.LVL105:
	.loc 1 61 5 view .LVU375
	.loc 1 61 5 is_stmt 0 view .LVU376
.LBE77:
.LBE78:
	.loc 1 67 58 discriminator 1 view .LVU377
	and	edx, 1
	je	.L102
	.loc 1 67 58 discriminator 2 view .LVU378
	movss	xmm0, DWORD PTR .LC29[rip]
.L102:
	.loc 1 67 18 discriminator 4 view .LVU379
	movss	DWORD PTR [rcx], xmm0
	.loc 1 66 36 is_stmt 1 discriminator 1 view .LVU380
	.loc 1 66 26 discriminator 2 view .LVU381
	add	rcx, 4
	cmp	rcx, r8
	jne	.L103
.LVL106:
	.loc 1 66 26 is_stmt 0 discriminator 2 view .LVU382
.LBE79:
.LBE73:
.LBE72:
.LBB82:
.LBB83:
	.loc 1 71 23 is_stmt 1 discriminator 2 view .LVU383
	.loc 1 71 27 is_stmt 0 discriminator 2 view .LVU384
	lea	edx, -1[r13]
.LBB84:
	.loc 1 74 47 view .LVU385
	pxor	xmm6, xmm6
	lea	esi, -2[r13]
	mov	QWORD PTR 56[rsp], r12
	cvtsi2ss	xmm6, edx
	mov	r11d, esi
	movd	xmm7, edx
	mov	QWORD PTR 64[rsp], rdi
	shr	r11d, 2
	pshufd	xmm4, xmm7, 0
	lea	r10, 0[0+rbx*4]
	movss	xmm5, DWORD PTR .LC37[rip]
	mov	ebx, r11d
.LVL107:
	.loc 1 74 47 view .LVU386
	sal	r11d, 2
	lea	rcx, [r10+r12]
	movdqa	xmm8, XMMWORD PTR .LC30[rip]
	.loc 1 72 27 discriminator 66562 view .LVU387
	movdqa	xmm2, XMMWORD PTR .LC39[rip]
	lea	r8, 4[r12+r10]
.LVL108:
	.loc 1 72 27 is_stmt 1 discriminator 2 view .LVU388
	.loc 1 74 47 is_stmt 0 view .LVU389
	mov	r9d, 1
	movss	xmm7, DWORD PTR .LC37[rip]
	movaps	xmm3, xmm6
	sal	rbx, 4
	lea	edi, 1[r11]
	shufps	xmm5, xmm5, 0
	shufps	xmm3, xmm3, 0
.LVL109:
	.p2align 4
	.p2align 3
.L104:
	.loc 1 74 47 view .LVU390
	lea	r12, [rbx+r8]
.LBE84:
.LBE83:
.LBE82:
.LBB87:
.LBB81:
.LBB80:
	.loc 1 67 58 discriminator 2 view .LVU391
	mov	rax, r8
	movdqa	xmm1, xmm8
	.p2align 6
	.p2align 4
	.p2align 3
.L107:
.LBE80:
.LBE81:
.LBE87:
.LBB88:
.LBB86:
.LBB85:
	.loc 1 73 13 is_stmt 1 view .LVU392
	.loc 1 74 40 is_stmt 0 discriminator 66560 view .LVU393
	movdqa	xmm0, xmm4
	add	rax, 16
	psubd	xmm0, xmm1
	.loc 1 72 27 discriminator 66562 view .LVU394
	paddd	xmm1, xmm2
	.loc 1 74 26 discriminator 66560 view .LVU395
	cvtdq2ps	xmm0, xmm0
	.loc 1 74 24 discriminator 66560 view .LVU396
	mulps	xmm0, xmm5
	.loc 1 74 45 discriminator 66560 view .LVU397
	divps	xmm0, xmm3
	.loc 1 73 50 discriminator 66560 view .LVU398
	movups	XMMWORD PTR -16[rax], xmm0
	.loc 1 72 37 is_stmt 1 discriminator 1 view .LVU399
	.loc 1 72 27 discriminator 2 view .LVU400
	cmp	r12, rax
	jne	.L107
	cmp	esi, r11d
	je	.L105
	mov	eax, edi
.L106:
.LVL110:
	.loc 1 73 13 view .LVU401
	.loc 1 74 40 is_stmt 0 discriminator 32768 view .LVU402
	mov	r12d, edx
	.loc 1 74 26 discriminator 32768 view .LVU403
	pxor	xmm0, xmm0
	.loc 1 74 40 discriminator 32768 view .LVU404
	sub	r12d, eax
	.loc 1 74 26 discriminator 32768 view .LVU405
	cvtsi2ss	xmm0, r12d
	.loc 1 74 24 discriminator 32768 view .LVU406
	mulss	xmm0, xmm7
	.loc 1 74 45 discriminator 32768 view .LVU407
	divss	xmm0, xmm6
	.loc 1 73 50 discriminator 32768 view .LVU408
	movss	DWORD PTR [rcx+rax*4], xmm0
	.loc 1 72 37 is_stmt 1 discriminator 1 view .LVU409
.LVL111:
	.loc 1 72 27 discriminator 2 view .LVU410
	.loc 1 72 27 is_stmt 0 discriminator 32770 view .LVU411
	add	rax, 1
.LVL112:
	.loc 1 72 27 discriminator 32770 view .LVU412
	cmp	edx, eax
	jg	.L106
.LVL113:
.L105:
	.loc 1 72 27 discriminator 32770 view .LVU413
.LBE85:
	.loc 1 71 33 is_stmt 1 discriminator 1 view .LVU414
	add	r9d, 1
.LVL114:
	.loc 1 71 23 discriminator 2 view .LVU415
	add	rcx, r10
	add	r8, r10
	cmp	r9d, edx
	jl	.L104
.LBE86:
.LBE88:
	.loc 1 253 17 is_stmt 0 view .LVU416
	mov	rdi, QWORD PTR 64[rsp]
.LVL115:
	.loc 1 253 5 is_stmt 1 view .LVU417
	.loc 1 253 17 is_stmt 0 view .LVU418
	mov	r12, QWORD PTR 56[rsp]
	mov	ecx, 1
	mov	rsi, QWORD PTR __imp___acrt_iob_func[rip]
	call	rsi
.LVL116:
	mov	rbx, rax
.LVL117:
	.loc 1 254 5 is_stmt 1 view .LVU419
	.loc 1 254 8 is_stmt 0 view .LVU420
	test	rdi, rdi
	je	.L110
	.loc 1 255 9 is_stmt 1 view .LVU421
	.loc 1 255 15 is_stmt 0 view .LVU422
	lea	rdx, .LC40[rip]
	mov	rcx, rdi
	call	"fopen"
.LVL118:
	.loc 1 255 15 view .LVU423
	mov	rbx, rax
.LVL119:
	.loc 1 256 9 is_stmt 1 view .LVU424
	.loc 1 256 12 is_stmt 0 view .LVU425
	test	rax, rax
	je	.L136
.L110:
	.loc 1 266 5 is_stmt 1 view .LVU426
	mov	r9d, r14d
	mov	r8d, r13d
	lea	rdx, .LC42[rip]
	mov	rcx, rbx
	mov	DWORD PTR 32[rsp], 12345
.LBB89:
	.loc 1 270 14 is_stmt 0 view .LVU427
	mov	edi, 1
.LBE89:
	.loc 1 266 5 view .LVU428
	call	__mingw_fprintf
.LVL120:
	.loc 1 267 5 is_stmt 1 view .LVU429
	mov	r9, rbx
	mov	r8d, 41
	mov	edx, 1
	lea	rcx, .LC43[rip]
	call	"fwrite"
.LVL121:
	.loc 1 269 5 view .LVU430
	.loc 1 270 5 view .LVU431
.LBB97:
	.loc 1 270 10 view .LVU432
	.loc 1 270 23 discriminator 2 view .LVU433
	mov	eax, DWORD PTR 72[rsp]
	mov	QWORD PTR 72[rsp], rsi
	add	eax, 1
	mov	DWORD PTR 56[rsp], eax
	jmp	.L113
.LVL122:
	.p2align 4,,10
	.p2align 3
.L111:
	.loc 1 270 34 discriminator 1 view .LVU434
	add	edi, 1
.LVL123:
	.loc 1 270 23 discriminator 2 view .LVU435
	cmp	edi, DWORD PTR 56[rsp]
	je	.L137
.L116:
	.loc 1 270 23 is_stmt 0 discriminator 2 view .LVU436
	mov	rax, r12
	mov	r12, rbp
.LVL124:
	.loc 1 270 23 discriminator 2 view .LVU437
	mov	rbp, rax
.LVL125:
.L113:
.LBB90:
	.loc 1 271 9 is_stmt 1 view .LVU438
	mov	r9d, r13d
	mov	r8, r15
	mov	rdx, rbp
	mov	rcx, r12
	call	"step"
.LVL126:
	.loc 1 273 9 view .LVU439
	.loc 1 274 9 view .LVU440
	.loc 1 275 9 view .LVU441
	.loc 1 277 9 view .LVU442
	.loc 1 271 9 is_stmt 0 view .LVU443
	imul	eax, edi, -858993459
	ror	eax
	.loc 1 277 12 view .LVU444
	cmp	eax, 429496729
	ja	.L111
	.loc 1 278 13 is_stmt 1 view .LVU445
	.loc 1 278 24 is_stmt 0 view .LVU446
	mov	edx, r13d
	mov	rcx, rbp
	lea	r14, 108[rsp]
	call	"total_heat"
.LVL127:
	.loc 1 279 23 view .LVU447
	mov	edx, r13d
	mov	rcx, rbp
	lea	rsi, 188[rsp]
	.loc 1 278 24 view .LVU448
	movsd	QWORD PTR 64[rsp], xmm0
	.loc 1 279 13 is_stmt 1 view .LVU449
	.loc 1 279 23 is_stmt 0 view .LVU450
	call	"max_temp"
.LVL128:
	.loc 1 280 13 view .LVU451
	lea	r8, 108[rsp]
	mov	edx, r13d
	mov	rcx, rbp
	.loc 1 279 23 view .LVU452
	movaps	xmm6, xmm0
	.loc 1 279 21 discriminator 1 view .LVU453
	movss	DWORD PTR 104[rsp], xmm0
	.loc 1 280 13 is_stmt 1 view .LVU454
	call	"temperature_hist"
.LVL129:
	.loc 1 281 13 view .LVU455
.LBB91:
.LBI91:
	.loc 1 170 13 view .LVU456
.LBB92:
	.loc 1 171 5 view .LVU457
	mov	r9, QWORD PTR 64[rsp]
	mov	r8d, edi
	mov	rcx, rbx
	lea	rdx, .LC44[rip]
	cvtss2sd	xmm6, xmm6
	movsd	QWORD PTR 32[rsp], xmm6
	movq	xmm3, r9
	call	__mingw_fprintf
.LVL130:
	.loc 1 172 5 view .LVU458
.LBB93:
	.loc 1 172 10 view .LVU459
	.loc 1 172 23 discriminator 2 view .LVU460
	.p2align 4
	.p2align 3
.L112:
	.loc 1 173 9 view .LVU461
	mov	r8d, DWORD PTR [r14]
	lea	rdx, .LC45[rip]
	mov	rcx, rbx
	.loc 1 172 23 is_stmt 0 discriminator 2 view .LVU462
	add	r14, 4
.LVL131:
	.loc 1 173 9 view .LVU463
	call	__mingw_fprintf
.LVL132:
	.loc 1 172 37 is_stmt 1 discriminator 1 view .LVU464
	.loc 1 172 23 discriminator 2 view .LVU465
	cmp	rsi, r14
	jne	.L112
.LBE93:
	.loc 1 174 5 view .LVU466
	mov	rdx, rbx
	mov	ecx, 10
.LBE92:
.LBE91:
.LBE90:
	.loc 1 270 34 is_stmt 0 discriminator 1 view .LVU467
	add	edi, 1
.LVL133:
.LBB96:
.LBB95:
.LBB94:
	.loc 1 174 5 view .LVU468
	call	"fputc"
.LVL134:
	.loc 1 174 5 view .LVU469
.LBE94:
.LBE95:
.LBE96:
	.loc 1 270 34 is_stmt 1 discriminator 1 view .LVU470
	.loc 1 270 23 discriminator 2 view .LVU471
	cmp	edi, DWORD PTR 56[rsp]
	jne	.L116
.L137:
	.loc 1 270 23 is_stmt 0 discriminator 2 view .LVU472
.LBE97:
	.loc 1 285 5 is_stmt 1 view .LVU473
	.loc 1 285 16 is_stmt 0 view .LVU474
	mov	ecx, 1
	call	[QWORD PTR 72[rsp]]
.LVL135:
	.loc 1 285 8 discriminator 1 view .LVU475
	cmp	rax, rbx
	je	.L114
	.loc 1 286 9 is_stmt 1 view .LVU476
	mov	rcx, rbx
	call	"fclose"
.LVL136:
.L114:
	.loc 1 288 5 view .LVU477
	mov	rcx, rbp
	call	"free"
.LVL137:
	.loc 1 289 5 view .LVU478
	mov	rcx, r12
	call	"free"
.LVL138:
	.loc 1 290 5 view .LVU479
	mov	rcx, r15
	call	"free"
.LVL139:
	.loc 1 291 5 view .LVU480
	.loc 1 232 16 is_stmt 0 view .LVU481
	xor	eax, eax
	jmp	.L86
.LVL140:
.L92:
.LBB98:
.LBB67:
.LBB64:
	.loc 1 212 16 is_stmt 1 view .LVU482
	.loc 1 212 21 is_stmt 0 view .LVU483
	lea	rdx, .LC34[rip]
	mov	rcx, rbp
	call	"strcmp"
.LVL141:
	.loc 1 212 19 discriminator 1 view .LVU484
	test	eax, eax
	je	.L94
	.loc 1 212 47 discriminator 2 view .LVU485
	lea	rdx, .LC35[rip]
	mov	rcx, rbp
	call	"strcmp"
.LVL142:
	.loc 1 212 43 discriminator 3 view .LVU486
	test	eax, eax
	jne	.L89
.L94:
	.loc 1 213 13 is_stmt 1 view .LVU487
	mov	rbx, QWORD PTR [r12]
.LVL143:
	.loc 1 213 13 is_stmt 0 view .LVU488
	mov	ecx, 1
	call	[QWORD PTR __imp___acrt_iob_func[rip]]
.LVL144:
	.loc 1 213 13 discriminator 1 view .LVU489
	mov	rcx, rax
	mov	rdx, rbx
	call	"usage"
.LVL145:
	.loc 1 214 13 is_stmt 1 view .LVU490
	.loc 1 214 13 is_stmt 0 view .LVU491
.LBE64:
.LBE67:
.LBE98:
	.loc 1 231 5 is_stmt 1 view .LVU492
	.loc 1 232 16 is_stmt 0 view .LVU493
	xor	eax, eax
	jmp	.L86
.LVL146:
.L136:
	.loc 1 257 13 is_stmt 1 view .LVU494
	.loc 1 258 30 is_stmt 0 view .LVU495
	call	[QWORD PTR __imp__errno[rip]]
.LVL147:
	.loc 1 257 13 discriminator 1 view .LVU496
	mov	ecx, DWORD PTR [rax]
	call	[QWORD PTR __imp_strerror[rip]]
.LVL148:
	.loc 1 257 13 discriminator 2 view .LVU497
	mov	ecx, 2
	.loc 1 257 13 discriminator 1 view .LVU498
	mov	rbx, rax
.LVL149:
	.loc 1 257 13 discriminator 2 view .LVU499
	call	rsi
.LVL150:
	.loc 1 257 13 discriminator 3 view .LVU500
	mov	r9, rbx
	mov	r8, rdi
	lea	rdx, .LC41[rip]
	mov	rcx, rax
	call	__mingw_fprintf
.LVL151:
.L133:
	.loc 1 259 13 is_stmt 1 view .LVU501
	mov	rcx, r12
	call	"free"
.LVL152:
	.loc 1 260 13 view .LVU502
	mov	rcx, rbp
	call	"free"
.LVL153:
	.loc 1 261 13 view .LVU503
	mov	rcx, r15
	call	"free"
.LVL154:
	.loc 1 262 13 view .LVU504
	.loc 1 247 16 is_stmt 0 view .LVU505
	mov	eax, 1
	jmp	.L86
.LVL155:
.L87:
.LBB99:
.LBB68:
	.loc 1 220 56 discriminator 2 view .LVU506
	mov	DWORD PTR 72[rsp], 100
	.loc 1 220 37 discriminator 1 view .LVU507
	mov	r14d, 100
.LBE68:
.LBE99:
	.loc 1 228 17 view .LVU508
	xor	edi, edi
.LBB100:
.LBB69:
	.loc 1 220 9 view .LVU509
	mov	r13d, 512
.LVL156:
	.loc 1 220 9 view .LVU510
	jmp	.L97
.LVL157:
.L117:
	.loc 1 220 9 view .LVU511
.LBE69:
.LBE100:
	.loc 1 243 9 is_stmt 1 view .LVU512
	mov	ecx, 2
	call	[QWORD PTR __imp___acrt_iob_func[rip]]
.LVL158:
	.loc 1 243 9 is_stmt 0 discriminator 1 view .LVU513
	mov	r9d, r13d
	mov	r8d, r13d
	lea	rdx, .LC36[rip]
	mov	rcx, rax
	call	__mingw_fprintf
.LVL159:
	.loc 1 244 9 is_stmt 1 view .LVU514
	jmp	.L133
	.cfi_endproc
.LFE35:
	.seh_endproc
	.section .rdata,"dr"
	.align 4
.LC0:
	.long	1056964608
	.align 4
.LC8:
	.long	1084227584
	.align 4
.LC9:
	.long	1092616192
	.align 4
.LC10:
	.long	1097859072
	.align 4
.LC11:
	.long	1101004800
	.align 4
.LC12:
	.long	1103626240
	.align 4
.LC13:
	.long	1106247680
	.align 4
.LC14:
	.long	1108082688
	.align 4
.LC15:
	.long	1109393408
	.align 4
.LC16:
	.long	1110704128
	.align 4
.LC17:
	.long	1112014848
	.align 4
.LC18:
	.long	1113325568
	.align 4
.LC19:
	.long	1114636288
	.align 4
.LC20:
	.long	1115815936
	.align 4
.LC21:
	.long	1116471296
	.align 4
.LC22:
	.long	1117126656
	.align 4
.LC23:
	.long	1117782016
	.align 4
.LC24:
	.long	1118437376
	.align 4
.LC25:
	.long	1119092736
	.align 4
.LC26:
	.long	1119748096
	.align 4
.LC28:
	.long	991775058
	.align 4
.LC29:
	.long	1047904911
	.align 16
.LC30:
	.long	1
	.long	2
	.long	3
	.long	4
	.align 4
.LC37:
	.long	1120403456
	.align 16
.LC39:
	.long	4
	.long	4
	.long	4
	.long	4
	.text
.Letext0:
	.file 2 "C:/Users/serge/AppData/Local/Temp/opencode/toolchain/w64devkit/include/corecrt.h"
	.file 3 "C:/Users/serge/AppData/Local/Temp/opencode/toolchain/w64devkit/include/stdint.h"
	.file 4 "C:/Users/serge/AppData/Local/Temp/opencode/toolchain/w64devkit/include/stdio.h"
	.file 5 "C:/Users/serge/AppData/Local/Temp/opencode/toolchain/w64devkit/include/string.h"
	.file 6 "C:/Users/serge/AppData/Local/Temp/opencode/toolchain/w64devkit/include/stdlib.h"
	.file 7 "C:/Users/serge/AppData/Local/Temp/opencode/toolchain/w64devkit/include/errno.h"
	.file 8 "<built-in>"
	.section	.debug_info,"dr"
.Ldebug_info0:
	.long	0x11f8
	.word	0x5
	.byte	0x1
	.byte	0x8
	.secrel32	.Ldebug_abbrev0
	.uleb128 0x20
	.ascii "GNU C23 16.2.0 -masm=intel -mtune=generic -march=x86-64 -g -O2\0"
	.byte	0x1d
	.byte	0x3
	.long	0x31647
	.secrel32	.LASF0
	.secrel32	.LASF1
	.secrel32	.LLRL85
	.quad	0
	.secrel32	.Ldebug_line0
	.uleb128 0x6
	.byte	0x4
	.byte	0x4
	.ascii "float\0"
	.uleb128 0x6
	.byte	0x8
	.byte	0x4
	.ascii "double\0"
	.uleb128 0x6
	.byte	0x1
	.byte	0x6
	.ascii "char\0"
	.uleb128 0x15
	.long	0x7d
	.uleb128 0x16
	.ascii "size_t\0"
	.byte	0x2
	.byte	0x23
	.byte	0x2c
	.long	0x99
	.uleb128 0x6
	.byte	0x8
	.byte	0x7
	.ascii "long long unsigned int\0"
	.uleb128 0x6
	.byte	0x8
	.byte	0x5
	.ascii "long long int\0"
	.uleb128 0x6
	.byte	0x2
	.byte	0x7
	.ascii "short unsigned int\0"
	.uleb128 0x6
	.byte	0x4
	.byte	0x5
	.ascii "int\0"
	.uleb128 0x6
	.byte	0x4
	.byte	0x5
	.ascii "long int\0"
	.uleb128 0xa
	.long	0x7d
	.uleb128 0xa
	.long	0xda
	.uleb128 0x6
	.byte	0x4
	.byte	0x7
	.ascii "unsigned int\0"
	.uleb128 0x6
	.byte	0x4
	.byte	0x7
	.ascii "long unsigned int\0"
	.uleb128 0x6
	.byte	0x1
	.byte	0x8
	.ascii "unsigned char\0"
	.uleb128 0x6
	.byte	0x1
	.byte	0x6
	.ascii "signed char\0"
	.uleb128 0x6
	.byte	0x2
	.byte	0x5
	.ascii "short int\0"
	.uleb128 0x16
	.ascii "uint32_t\0"
	.byte	0x3
	.byte	0x28
	.byte	0x14
	.long	0xf7
	.uleb128 0x1b
	.ascii "_iobuf\0"
	.byte	0x30
	.byte	0x4
	.byte	0x21
	.byte	0xa
	.long	0x1ea
	.uleb128 0x9
	.ascii "_ptr\0"
	.byte	0x4
	.byte	0x25
	.byte	0xb
	.long	0xed
	.byte	0
	.uleb128 0x9
	.ascii "_cnt\0"
	.byte	0x4
	.byte	0x26
	.byte	0x9
	.long	0xda
	.byte	0x8
	.uleb128 0x9
	.ascii "_base\0"
	.byte	0x4
	.byte	0x27
	.byte	0xb
	.long	0xed
	.byte	0x10
	.uleb128 0x9
	.ascii "_flag\0"
	.byte	0x4
	.byte	0x28
	.byte	0x9
	.long	0xda
	.byte	0x18
	.uleb128 0x9
	.ascii "_file\0"
	.byte	0x4
	.byte	0x29
	.byte	0x9
	.long	0xda
	.byte	0x1c
	.uleb128 0x9
	.ascii "_charbuf\0"
	.byte	0x4
	.byte	0x2a
	.byte	0x9
	.long	0xda
	.byte	0x20
	.uleb128 0x9
	.ascii "_bufsiz\0"
	.byte	0x4
	.byte	0x2b
	.byte	0x9
	.long	0xda
	.byte	0x24
	.uleb128 0x9
	.ascii "_tmpfname\0"
	.byte	0x4
	.byte	0x2c
	.byte	0xb
	.long	0xed
	.byte	0x28
	.byte	0
	.uleb128 0x16
	.ascii "FILE\0"
	.byte	0x4
	.byte	0x2f
	.byte	0x19
	.long	0x15a
	.uleb128 0x15
	.long	0x6a
	.uleb128 0x6
	.byte	0x10
	.byte	0x4
	.ascii "long double\0"
	.uleb128 0x1b
	.ascii "stats\0"
	.byte	0x60
	.byte	0x1
	.byte	0x31
	.byte	0x8
	.long	0x246
	.uleb128 0x9
	.ascii "total\0"
	.byte	0x1
	.byte	0x32
	.byte	0xc
	.long	0x73
	.byte	0
	.uleb128 0x9
	.ascii "tmax\0"
	.byte	0x1
	.byte	0x33
	.byte	0xb
	.long	0x6a
	.byte	0x8
	.uleb128 0x9
	.ascii "hist\0"
	.byte	0x1
	.byte	0x34
	.byte	0x9
	.long	0x24b
	.byte	0xc
	.byte	0
	.uleb128 0x15
	.long	0x20b
	.uleb128 0x21
	.long	0xda
	.long	0x25b
	.uleb128 0x22
	.long	0x99
	.byte	0x13
	.byte	0
	.uleb128 0xd
	.ascii "fputc\0"
	.byte	0x4
	.word	0x23d
	.byte	0xf
	.long	0xda
	.long	0x279
	.uleb128 0x4
	.long	0xda
	.uleb128 0x4
	.long	0x279
	.byte	0
	.uleb128 0xa
	.long	0x1ea
	.uleb128 0x12
	.ascii "memset\0"
	.byte	0x5
	.byte	0x35
	.byte	0x12
	.long	0x2a1
	.long	0x2a1
	.uleb128 0x4
	.long	0x2a1
	.uleb128 0x4
	.long	0xda
	.uleb128 0x4
	.long	0x99
	.byte	0
	.uleb128 0x23
	.byte	0x8
	.uleb128 0xd
	.ascii "strtol\0"
	.byte	0x6
	.word	0x199
	.byte	0x10
	.long	0xe1
	.long	0x2c7
	.uleb128 0x4
	.long	0x2cc
	.uleb128 0x4
	.long	0x2d6
	.uleb128 0x4
	.long	0xda
	.byte	0
	.uleb128 0xa
	.long	0x85
	.uleb128 0x1c
	.long	0x2c7
	.uleb128 0xa
	.long	0xed
	.uleb128 0x1c
	.long	0x2d1
	.uleb128 0x12
	.ascii "strcmp\0"
	.byte	0x5
	.byte	0x3f
	.byte	0xf
	.long	0xda
	.long	0x2f9
	.uleb128 0x4
	.long	0x2c7
	.uleb128 0x4
	.long	0x2c7
	.byte	0
	.uleb128 0xd
	.ascii "fclose\0"
	.byte	0x4
	.word	0x21f
	.byte	0xf
	.long	0xda
	.long	0x313
	.uleb128 0x4
	.long	0x279
	.byte	0
	.uleb128 0x12
	.ascii "strerror\0"
	.byte	0x5
	.byte	0x59
	.byte	0x19
	.long	0xed
	.long	0x32e
	.uleb128 0x4
	.long	0xda
	.byte	0
	.uleb128 0x24
	.ascii "_errno\0"
	.byte	0x7
	.byte	0x11
	.byte	0x1d
	.long	0xf2
	.uleb128 0xd
	.ascii "fopen\0"
	.byte	0x4
	.word	0x23b
	.byte	0x11
	.long	0x279
	.long	0x35b
	.uleb128 0x4
	.long	0x2cc
	.uleb128 0x4
	.long	0x2cc
	.byte	0
	.uleb128 0x25
	.ascii "free\0"
	.byte	0x6
	.word	0x1c8
	.byte	0x10
	.long	0x36f
	.uleb128 0x4
	.long	0x2a1
	.byte	0
	.uleb128 0x26
	.ascii "fprintf\0"
	.byte	0x4
	.word	0x15a
	.byte	0x5
	.ascii "__mingw_fprintf\0"
	.long	0xda
	.long	0x3a0
	.uleb128 0x4
	.long	0x279
	.uleb128 0x4
	.long	0x2c7
	.uleb128 0x27
	.byte	0
	.uleb128 0xd
	.ascii "malloc\0"
	.byte	0x6
	.word	0x1c9
	.byte	0x11
	.long	0x2a1
	.long	0x3ba
	.uleb128 0x4
	.long	0x99
	.byte	0
	.uleb128 0xd
	.ascii "calloc\0"
	.byte	0x6
	.word	0x1c7
	.byte	0x11
	.long	0x2a1
	.long	0x3d9
	.uleb128 0x4
	.long	0x99
	.uleb128 0x4
	.long	0x99
	.byte	0
	.uleb128 0x12
	.ascii "__acrt_iob_func\0"
	.byte	0x4
	.byte	0x65
	.byte	0x17
	.long	0x279
	.long	0x3fb
	.uleb128 0x4
	.long	0xf7
	.byte	0
	.uleb128 0x28
	.ascii "main\0"
	.byte	0x1
	.byte	0xe1
	.byte	0x5
	.long	0xda
	.quad	.LFB35
	.quad	.LFE35-.LFB35
	.uleb128 0x1
	.byte	0x9c
	.long	0xb53
	.uleb128 0x5
	.ascii "argc\0"
	.byte	0xe1
	.byte	0xe
	.long	0xda
	.secrel32	.LLST49
	.secrel32	.LVUS49
	.uleb128 0x5
	.ascii "argv\0"
	.byte	0xe1
	.byte	0x1b
	.long	0x2d1
	.secrel32	.LLST50
	.secrel32	.LVUS50
	.uleb128 0x17
	.ascii "n\0"
	.byte	0xe2
	.byte	0x9
	.long	0xda
	.uleb128 0x3
	.byte	0x91
	.sleb128 -232
	.uleb128 0x17
	.ascii "steps\0"
	.byte	0xe3
	.byte	0x9
	.long	0xda
	.uleb128 0x3
	.byte	0x91
	.sleb128 -228
	.uleb128 0x29
	.secrel32	.LASF2
	.byte	0x1
	.byte	0xe4
	.byte	0x11
	.long	0x2c7
	.secrel32	.LLST51
	.secrel32	.LVUS51
	.uleb128 0x3
	.ascii "rc\0"
	.byte	0xe6
	.byte	0x9
	.long	0xda
	.secrel32	.LLST52
	.secrel32	.LVUS52
	.uleb128 0x3
	.ascii "cells\0"
	.byte	0xee
	.byte	0xc
	.long	0x8a
	.secrel32	.LLST53
	.secrel32	.LVUS53
	.uleb128 0x3
	.ascii "cur\0"
	.byte	0xef
	.byte	0xc
	.long	0xb53
	.secrel32	.LLST54
	.secrel32	.LVUS54
	.uleb128 0x3
	.ascii "next\0"
	.byte	0xf0
	.byte	0xc
	.long	0xb53
	.secrel32	.LLST55
	.secrel32	.LVUS55
	.uleb128 0x3
	.ascii "alpha\0"
	.byte	0xf1
	.byte	0xc
	.long	0xb53
	.secrel32	.LLST56
	.secrel32	.LVUS56
	.uleb128 0x3
	.ascii "out\0"
	.byte	0xfd
	.byte	0xb
	.long	0x279
	.secrel32	.LLST57
	.secrel32	.LVUS57
	.uleb128 0x2a
	.ascii "st\0"
	.byte	0x1
	.word	0x10d
	.byte	0x12
	.long	0x20b
	.uleb128 0x3
	.byte	0x91
	.sleb128 -224
	.uleb128 0x2b
	.secrel32	.LLRL76
	.long	0x690
	.uleb128 0x1d
	.ascii "s\0"
	.word	0x10e
	.byte	0xe
	.long	0xda
	.secrel32	.LLST77
	.secrel32	.LVUS77
	.uleb128 0x7
	.secrel32	.LLRL78
	.uleb128 0x1d
	.ascii "tmp\0"
	.word	0x111
	.byte	0x10
	.long	0xb53
	.secrel32	.LLST79
	.secrel32	.LVUS79
	.uleb128 0x2c
	.long	0xd97
	.quad	.LBI91
	.byte	.LVU456
	.secrel32	.LLRL80
	.byte	0x1
	.word	0x119
	.byte	0xd
	.long	0x608
	.uleb128 0xb
	.long	0xda9
	.secrel32	.LLST81
	.secrel32	.LVUS81
	.uleb128 0xb
	.long	0xdb2
	.secrel32	.LLST82
	.secrel32	.LVUS82
	.uleb128 0xb
	.long	0xdc1
	.secrel32	.LLST83
	.secrel32	.LVUS83
	.uleb128 0x2d
	.long	0xdca
	.quad	.LBB93
	.quad	.LBE93-.LBB93
	.long	0x5bb
	.uleb128 0xe
	.long	0xdcb
	.secrel32	.LLST84
	.secrel32	.LVUS84
	.uleb128 0xf
	.quad	.LVL132
	.long	0x36f
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC45
	.byte	0
	.byte	0
	.uleb128 0x2
	.quad	.LVL130
	.long	0x36f
	.long	0x5ee
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC44
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x2
	.byte	0x77
	.sleb128 32
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x17
	.uleb128 0x73
	.byte	0
	.uleb128 0xf
	.quad	.LVL134
	.long	0x25b
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x3a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0x2
	.quad	.LVL126
	.long	0xfbe
	.long	0x632
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x7c
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x7f
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL127
	.long	0xf30
	.long	0x650
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL128
	.long	0xe8e
	.long	0x66e
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.byte	0
	.uleb128 0xf
	.quad	.LVL129
	.long	0xddb
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x78
	.sleb128 0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x2e
	.long	0xb58
	.quad	.LBI59
	.byte	.LVU282
	.secrel32	.LLRL58
	.byte	0x1
	.byte	0xe6
	.byte	0xe
	.long	0x818
	.uleb128 0xb
	.long	0xb6e
	.secrel32	.LLST59
	.secrel32	.LVUS59
	.uleb128 0xb
	.long	0xb7a
	.secrel32	.LLST60
	.secrel32	.LVUS60
	.uleb128 0xb
	.long	0xb86
	.secrel32	.LLST61
	.secrel32	.LVUS61
	.uleb128 0xb
	.long	0xb8f
	.secrel32	.LLST62
	.secrel32	.LVUS62
	.uleb128 0xb
	.long	0xb9c
	.secrel32	.LLST63
	.secrel32	.LVUS63
	.uleb128 0x13
	.long	0xba8
	.secrel32	.LLRL64
	.uleb128 0xe
	.long	0xba9
	.secrel32	.LLST65
	.secrel32	.LVUS65
	.uleb128 0x2
	.quad	.LVL73
	.long	0xbb9
	.long	0x719
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x3
	.byte	0x91
	.sleb128 -232
	.byte	0
	.uleb128 0x2
	.quad	.LVL77
	.long	0x2db
	.long	0x73e
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC31
	.byte	0
	.uleb128 0x2
	.quad	.LVL78
	.long	0x2db
	.long	0x763
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC32
	.byte	0
	.uleb128 0x2
	.quad	.LVL81
	.long	0xbb9
	.long	0x77c
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x3
	.byte	0x91
	.sleb128 -228
	.byte	0
	.uleb128 0x2
	.quad	.LVL87
	.long	0x2db
	.long	0x7a1
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC33
	.byte	0
	.uleb128 0x2
	.quad	.LVL141
	.long	0x2db
	.long	0x7c6
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC34
	.byte	0
	.uleb128 0x2
	.quad	.LVL142
	.long	0x2db
	.long	0x7eb
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC35
	.byte	0
	.uleb128 0x2
	.quad	.LVL144
	.long	0x3d9
	.long	0x802
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0xf
	.quad	.LVL145
	.long	0xc66
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x1e
	.long	0x1159
	.secrel32	.LLRL66
	.byte	0xfa
	.long	0x87d
	.uleb128 0x14
	.long	0x116e
	.uleb128 0x14
	.long	0x117b
	.uleb128 0xe
	.long	0x1188
	.secrel32	.LLST67
	.secrel32	.LVUS67
	.uleb128 0x13
	.long	0x1195
	.secrel32	.LLRL68
	.uleb128 0x2f
	.long	0x1196
	.uleb128 0x30
	.long	0x11a1
	.quad	.LBI75
	.byte	.LVU361
	.secrel32	.LLRL69
	.byte	0x1
	.byte	0x43
	.byte	0x15
	.uleb128 0xb
	.long	0x11b5
	.secrel32	.LLST70
	.secrel32	.LVUS70
	.uleb128 0xe
	.long	0x11c2
	.secrel32	.LLST71
	.secrel32	.LVUS71
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x1e
	.long	0x1119
	.secrel32	.LLRL72
	.byte	0xfb
	.long	0x8c4
	.uleb128 0x14
	.long	0x1130
	.uleb128 0x14
	.long	0x1139
	.uleb128 0x13
	.long	0x1142
	.secrel32	.LLRL72
	.uleb128 0xe
	.long	0x1143
	.secrel32	.LLST73
	.secrel32	.LVUS73
	.uleb128 0x13
	.long	0x114c
	.secrel32	.LLRL74
	.uleb128 0xe
	.long	0x114d
	.secrel32	.LLST75
	.secrel32	.LVUS75
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x10
	.quad	.LVL69
	.long	0x11d1
	.uleb128 0x2
	.quad	.LVL83
	.long	0x3d9
	.long	0x8e8
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x32
	.byte	0
	.uleb128 0x2
	.quad	.LVL84
	.long	0xc66
	.long	0x900
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL94
	.long	0x3ba
	.long	0x91d
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x34
	.byte	0
	.uleb128 0x2
	.quad	.LVL97
	.long	0x3ba
	.long	0x93c
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x4
	.byte	0x73
	.sleb128 0
	.byte	0x12
	.byte	0x1e
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x34
	.byte	0
	.uleb128 0x2
	.quad	.LVL99
	.long	0x3a0
	.long	0x954
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL116
	.long	0x3d9
	.long	0x96b
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0x2
	.quad	.LVL118
	.long	0x33d
	.long	0x990
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC40
	.byte	0
	.uleb128 0x2
	.quad	.LVL120
	.long	0x36f
	.long	0x9c9
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC42
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x2
	.byte	0x7e
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x2
	.byte	0x77
	.sleb128 32
	.uleb128 0x3
	.byte	0xa
	.word	0x3039
	.byte	0
	.uleb128 0x2
	.quad	.LVL121
	.long	0x11e0
	.long	0x9f9
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC43
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x8
	.byte	0x29
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL135
	.long	0x3d9
	.long	0xa10
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0x2
	.quad	.LVL136
	.long	0x2f9
	.long	0xa28
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL137
	.long	0x35b
	.long	0xa40
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL138
	.long	0x35b
	.long	0xa58
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x7c
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL139
	.long	0x35b
	.long	0xa70
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x7f
	.sleb128 0
	.byte	0
	.uleb128 0x10
	.quad	.LVL147
	.long	0x32e
	.uleb128 0x10
	.quad	.LVL148
	.long	0x313
	.uleb128 0x2
	.quad	.LVL150
	.long	0x3d9
	.long	0xaa1
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x32
	.byte	0
	.uleb128 0x2
	.quad	.LVL151
	.long	0x36f
	.long	0xacc
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC41
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL152
	.long	0x35b
	.long	0xae4
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x7c
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL153
	.long	0x35b
	.long	0xafc
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL154
	.long	0x35b
	.long	0xb14
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x7f
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL158
	.long	0x3d9
	.long	0xb2b
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x32
	.byte	0
	.uleb128 0xf
	.quad	.LVL159
	.long	0x36f
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC36
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0xa
	.long	0x6a
	.uleb128 0x1f
	.ascii "parse_args\0"
	.byte	0xc7
	.byte	0xc
	.long	0xda
	.long	0xbb4
	.uleb128 0x8
	.ascii "argc\0"
	.byte	0xc7
	.byte	0x1b
	.long	0xda
	.uleb128 0x8
	.ascii "argv\0"
	.byte	0xc7
	.byte	0x28
	.long	0x2d1
	.uleb128 0x8
	.ascii "n\0"
	.byte	0xc7
	.byte	0x33
	.long	0xf2
	.uleb128 0x8
	.ascii "steps\0"
	.byte	0xc7
	.byte	0x3b
	.long	0xf2
	.uleb128 0x31
	.secrel32	.LASF2
	.byte	0x1
	.byte	0xc8
	.byte	0x24
	.long	0xbb4
	.uleb128 0x11
	.uleb128 0xc
	.ascii "k\0"
	.byte	0xc9
	.byte	0xe
	.long	0xda
	.byte	0
	.byte	0
	.uleb128 0xa
	.long	0x2c7
	.uleb128 0x18
	.ascii "parse_int\0"
	.byte	0xbb
	.byte	0xc
	.long	0xda
	.quad	.LFB33
	.quad	.LFE33-.LFB33
	.uleb128 0x1
	.byte	0x9c
	.long	0xc66
	.uleb128 0x5
	.ascii "text\0"
	.byte	0xbb
	.byte	0x22
	.long	0x2c7
	.secrel32	.LLST37
	.secrel32	.LVUS37
	.uleb128 0x5
	.ascii "value\0"
	.byte	0xbb
	.byte	0x2d
	.long	0xf2
	.secrel32	.LLST38
	.secrel32	.LVUS38
	.uleb128 0x17
	.ascii "end\0"
	.byte	0xbc
	.byte	0xb
	.long	0xed
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0x3
	.ascii "v\0"
	.byte	0xbe
	.byte	0xa
	.long	0xe1
	.secrel32	.LLST39
	.secrel32	.LVUS39
	.uleb128 0x10
	.quad	.LVL47
	.long	0x32e
	.uleb128 0x2
	.quad	.LVL48
	.long	0x2a3
	.long	0xc58
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x1
	.byte	0x3a
	.byte	0
	.uleb128 0x10
	.quad	.LVL50
	.long	0x32e
	.byte	0
	.uleb128 0x19
	.ascii "usage\0"
	.byte	0xb1
	.quad	.LFB32
	.quad	.LFE32-.LFB32
	.uleb128 0x1
	.byte	0x9c
	.long	0xd97
	.uleb128 0x5
	.ascii "f\0"
	.byte	0xb1
	.byte	0x19
	.long	0x279
	.secrel32	.LLST35
	.secrel32	.LVUS35
	.uleb128 0x5
	.ascii "prog\0"
	.byte	0xb1
	.byte	0x28
	.long	0x2c7
	.secrel32	.LLST36
	.secrel32	.LVUS36
	.uleb128 0x2
	.quad	.LVL40
	.long	0x36f
	.long	0xcd5
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC3
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0
	.uleb128 0x2
	.quad	.LVL41
	.long	0x36f
	.long	0xd06
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC4
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x1
	.byte	0x38
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x3
	.byte	0xa
	.word	0x1000
	.byte	0
	.uleb128 0x2
	.quad	.LVL42
	.long	0x36f
	.long	0xd39
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC5
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x1
	.byte	0x3a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x5
	.byte	0xc
	.long	0x186a0
	.byte	0
	.uleb128 0x2
	.quad	.LVL43
	.long	0x11e0
	.long	0xd69
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC6
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x8
	.byte	0x3e
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x32
	.quad	.LVL45
	.long	0x11e0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC7
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x8
	.byte	0x35
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0
	.byte	0
	.uleb128 0x1a
	.ascii "print_stats\0"
	.byte	0xaa
	.long	0xdd6
	.uleb128 0x8
	.ascii "f\0"
	.byte	0xaa
	.byte	0x1f
	.long	0x279
	.uleb128 0x8
	.ascii "step_no\0"
	.byte	0xaa
	.byte	0x26
	.long	0xda
	.uleb128 0x8
	.ascii "s\0"
	.byte	0xaa
	.byte	0x43
	.long	0xdd6
	.uleb128 0x11
	.uleb128 0xc
	.ascii "b\0"
	.byte	0xac
	.byte	0xe
	.long	0xda
	.byte	0
	.byte	0
	.uleb128 0xa
	.long	0x246
	.uleb128 0x19
	.ascii "temperature_hist\0"
	.byte	0x88
	.quad	.LFB30
	.quad	.LFE30-.LFB30
	.uleb128 0x1
	.byte	0x9c
	.long	0xe89
	.uleb128 0x5
	.ascii "t\0"
	.byte	0x88
	.byte	0x2b
	.long	0xe89
	.secrel32	.LLST40
	.secrel32	.LVUS40
	.uleb128 0x5
	.ascii "n\0"
	.byte	0x88
	.byte	0x32
	.long	0xda
	.secrel32	.LLST41
	.secrel32	.LVUS41
	.uleb128 0x5
	.ascii "hist\0"
	.byte	0x88
	.byte	0x3a
	.long	0xf2
	.secrel32	.LLST42
	.secrel32	.LVUS42
	.uleb128 0x7
	.secrel32	.LLRL43
	.uleb128 0x3
	.ascii "j\0"
	.byte	0x8b
	.byte	0xe
	.long	0xda
	.secrel32	.LLST44
	.secrel32	.LVUS44
	.uleb128 0x7
	.secrel32	.LLRL45
	.uleb128 0x3
	.ascii "i\0"
	.byte	0x8c
	.byte	0x12
	.long	0xda
	.secrel32	.LLST46
	.secrel32	.LVUS46
	.uleb128 0x7
	.secrel32	.LLRL47
	.uleb128 0x3
	.ascii "v\0"
	.byte	0x8d
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST48
	.secrel32	.LVUS48
	.uleb128 0xc
	.ascii "b\0"
	.byte	0x8e
	.byte	0x11
	.long	0xda
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0xa
	.long	0x1f7
	.uleb128 0x18
	.ascii "max_temp\0"
	.byte	0x79
	.byte	0xe
	.long	0x6a
	.quad	.LFB29
	.quad	.LFE29-.LFB29
	.uleb128 0x1
	.byte	0x9c
	.long	0xf30
	.uleb128 0x5
	.ascii "t\0"
	.byte	0x79
	.byte	0x24
	.long	0xe89
	.secrel32	.LLST26
	.secrel32	.LVUS26
	.uleb128 0x5
	.ascii "n\0"
	.byte	0x79
	.byte	0x2b
	.long	0xda
	.secrel32	.LLST27
	.secrel32	.LVUS27
	.uleb128 0x3
	.ascii "tmax\0"
	.byte	0x7a
	.byte	0xb
	.long	0x6a
	.secrel32	.LLST28
	.secrel32	.LVUS28
	.uleb128 0x7
	.secrel32	.LLRL29
	.uleb128 0x3
	.ascii "j\0"
	.byte	0x7c
	.byte	0xe
	.long	0xda
	.secrel32	.LLST30
	.secrel32	.LVUS30
	.uleb128 0x7
	.secrel32	.LLRL31
	.uleb128 0x3
	.ascii "i\0"
	.byte	0x7d
	.byte	0x12
	.long	0xda
	.secrel32	.LLST32
	.secrel32	.LVUS32
	.uleb128 0x7
	.secrel32	.LLRL33
	.uleb128 0x3
	.ascii "v\0"
	.byte	0x7e
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST34
	.secrel32	.LVUS34
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x18
	.ascii "total_heat\0"
	.byte	0x6d
	.byte	0xf
	.long	0x73
	.quad	.LFB28
	.quad	.LFE28-.LFB28
	.uleb128 0x1
	.byte	0x9c
	.long	0xfbe
	.uleb128 0x5
	.ascii "t\0"
	.byte	0x6d
	.byte	0x27
	.long	0xe89
	.secrel32	.LLST19
	.secrel32	.LVUS19
	.uleb128 0x5
	.ascii "n\0"
	.byte	0x6d
	.byte	0x2e
	.long	0xda
	.secrel32	.LLST20
	.secrel32	.LVUS20
	.uleb128 0x3
	.ascii "total\0"
	.byte	0x6e
	.byte	0xc
	.long	0x73
	.secrel32	.LLST21
	.secrel32	.LVUS21
	.uleb128 0x7
	.secrel32	.LLRL22
	.uleb128 0x3
	.ascii "j\0"
	.byte	0x70
	.byte	0xe
	.long	0xda
	.secrel32	.LLST23
	.secrel32	.LVUS23
	.uleb128 0x7
	.secrel32	.LLRL24
	.uleb128 0x3
	.ascii "i\0"
	.byte	0x71
	.byte	0x12
	.long	0xda
	.secrel32	.LLST25
	.secrel32	.LVUS25
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x19
	.ascii "step\0"
	.byte	0x51
	.quad	.LFB27
	.quad	.LFE27-.LFB27
	.uleb128 0x1
	.byte	0x9c
	.long	0x1119
	.uleb128 0x5
	.ascii "cur\0"
	.byte	0x51
	.byte	0x1f
	.long	0xe89
	.secrel32	.LLST0
	.secrel32	.LVUS0
	.uleb128 0x5
	.ascii "next\0"
	.byte	0x51
	.byte	0x2b
	.long	0xb53
	.secrel32	.LLST1
	.secrel32	.LVUS1
	.uleb128 0x5
	.ascii "alpha\0"
	.byte	0x51
	.byte	0x3e
	.long	0xe89
	.secrel32	.LLST2
	.secrel32	.LVUS2
	.uleb128 0x5
	.ascii "n\0"
	.byte	0x51
	.byte	0x49
	.long	0xda
	.secrel32	.LLST3
	.secrel32	.LVUS3
	.uleb128 0x7
	.secrel32	.LLRL4
	.uleb128 0x3
	.ascii "i\0"
	.byte	0x52
	.byte	0xe
	.long	0xda
	.secrel32	.LLST5
	.secrel32	.LVUS5
	.uleb128 0x7
	.secrel32	.LLRL6
	.uleb128 0x3
	.ascii "j\0"
	.byte	0x53
	.byte	0x12
	.long	0xda
	.secrel32	.LLST7
	.secrel32	.LVUS7
	.uleb128 0x7
	.secrel32	.LLRL8
	.uleb128 0xc
	.ascii "k\0"
	.byte	0x54
	.byte	0x14
	.long	0x8a
	.uleb128 0x3
	.ascii "am\0"
	.byte	0x56
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST9
	.secrel32	.LVUS9
	.uleb128 0x3
	.ascii "an\0"
	.byte	0x57
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST10
	.secrel32	.LVUS10
	.uleb128 0x3
	.ascii "as\0"
	.byte	0x58
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST11
	.secrel32	.LVUS11
	.uleb128 0x3
	.ascii "aw\0"
	.byte	0x59
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST12
	.secrel32	.LVUS12
	.uleb128 0x3
	.ascii "ae\0"
	.byte	0x5a
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST13
	.secrel32	.LVUS13
	.uleb128 0x3
	.ascii "cn\0"
	.byte	0x5c
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST14
	.secrel32	.LVUS14
	.uleb128 0x3
	.ascii "cs\0"
	.byte	0x5d
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST15
	.secrel32	.LVUS15
	.uleb128 0x3
	.ascii "cw\0"
	.byte	0x5e
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST16
	.secrel32	.LVUS16
	.uleb128 0x3
	.ascii "ce\0"
	.byte	0x5f
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST17
	.secrel32	.LVUS17
	.uleb128 0x3
	.ascii "v\0"
	.byte	0x60
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST18
	.secrel32	.LVUS18
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x1a
	.ascii "init_temperature\0"
	.byte	0x46
	.long	0x1159
	.uleb128 0x8
	.ascii "t\0"
	.byte	0x46
	.byte	0x25
	.long	0xb53
	.uleb128 0x8
	.ascii "n\0"
	.byte	0x46
	.byte	0x2c
	.long	0xda
	.uleb128 0x11
	.uleb128 0xc
	.ascii "i\0"
	.byte	0x47
	.byte	0xe
	.long	0xda
	.uleb128 0x11
	.uleb128 0xc
	.ascii "j\0"
	.byte	0x48
	.byte	0x12
	.long	0xda
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x1a
	.ascii "init_materials\0"
	.byte	0x40
	.long	0x11a1
	.uleb128 0x8
	.ascii "alpha\0"
	.byte	0x40
	.byte	0x23
	.long	0xb53
	.uleb128 0x8
	.ascii "cells\0"
	.byte	0x40
	.byte	0x31
	.long	0x8a
	.uleb128 0xc
	.ascii "state\0"
	.byte	0x41
	.byte	0xe
	.long	0x149
	.uleb128 0x11
	.uleb128 0xc
	.ascii "k\0"
	.byte	0x42
	.byte	0x11
	.long	0x8a
	.byte	0
	.byte	0
	.uleb128 0x1f
	.ascii "rng_next\0"
	.byte	0x37
	.byte	0x11
	.long	0x149
	.long	0x11cc
	.uleb128 0x8
	.ascii "state\0"
	.byte	0x37
	.byte	0x24
	.long	0x11cc
	.uleb128 0xc
	.ascii "x\0"
	.byte	0x38
	.byte	0xe
	.long	0x149
	.byte	0
	.uleb128 0xa
	.long	0x149
	.uleb128 0x33
	.ascii "__main\0"
	.ascii "__main\0"
	.uleb128 0x34
	.ascii "fwrite\0"
	.ascii "__builtin_fwrite\0"
	.byte	0x8
	.byte	0
	.byte	0
	.section	.debug_abbrev,"dr"
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x49
	.byte	0
	.uleb128 0x2
	.uleb128 0x18
	.uleb128 0x7e
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x55
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x5
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x34
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x11
	.uleb128 0xb
	.byte	0x1
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x55
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0x5
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x17
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x18
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x19
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 13
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1a
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 13
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x20
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1b
	.uleb128 0x13
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1c
	.uleb128 0x37
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1d
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x1e
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x58
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0x21
	.sleb128 5
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1f
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x20
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x20
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0x8
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x90
	.uleb128 0xb
	.uleb128 0x91
	.uleb128 0x6
	.uleb128 0x3
	.uleb128 0x1f
	.uleb128 0x1b
	.uleb128 0x1f
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x21
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x22
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x23
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x24
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x25
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x26
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x6e
	.uleb128 0x8
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x27
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x28
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x29
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x2a
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x2b
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2c
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x52
	.uleb128 0x1
	.uleb128 0x2138
	.uleb128 0xb
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0x5
	.uleb128 0x57
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2d
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2e
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x52
	.uleb128 0x1
	.uleb128 0x2138
	.uleb128 0xb
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2f
	.uleb128 0x34
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x30
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x52
	.uleb128 0x1
	.uleb128 0x2138
	.uleb128 0xb
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x31
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x32
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x82
	.uleb128 0x19
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x33
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x6e
	.uleb128 0x8
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x34
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x6e
	.uleb128 0x8
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_loclists,"dr"
	.long	.Ldebug_loc3-.Ldebug_loc2
.Ldebug_loc2:
	.word	0x5
	.byte	0x8
	.byte	0
	.long	0
.Ldebug_loc0:
.LVUS49:
	.uleb128 0
	.uleb128 .LVU276
	.uleb128 .LVU276
	.uleb128 .LVU308
	.uleb128 .LVU308
	.uleb128 .LVU315
	.uleb128 .LVU315
	.uleb128 .LVU330
	.uleb128 .LVU330
	.uleb128 .LVU482
	.uleb128 .LVU482
	.uleb128 .LVU494
	.uleb128 .LVU494
	.uleb128 .LVU506
	.uleb128 .LVU506
	.uleb128 .LVU510
	.uleb128 .LVU510
	.uleb128 0
.LLST49:
	.byte	0x6
	.quad	.LVL68
	.byte	0x4
	.uleb128 .LVL68-.LVL68
	.uleb128 .LVL69-1-.LVL68
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL69-1-.LVL68
	.uleb128 .LVL82-.LVL68
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL82-.LVL68
	.uleb128 .LVL86-.LVL68
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL86-.LVL68
	.uleb128 .LVL91-.LVL68
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL91-.LVL68
	.uleb128 .LVL140-.LVL68
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL140-.LVL68
	.uleb128 .LVL146-.LVL68
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL146-.LVL68
	.uleb128 .LVL155-.LVL68
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL155-.LVL68
	.uleb128 .LVL156-.LVL68
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL156-.LVL68
	.uleb128 .LFE35-.LVL68
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS50:
	.uleb128 0
	.uleb128 .LVU276
	.uleb128 .LVU276
	.uleb128 .LVU314
	.uleb128 .LVU314
	.uleb128 .LVU315
	.uleb128 .LVU315
	.uleb128 .LVU345
	.uleb128 .LVU345
	.uleb128 .LVU482
	.uleb128 .LVU482
	.uleb128 .LVU494
	.uleb128 .LVU494
	.uleb128 .LVU506
	.uleb128 .LVU506
	.uleb128 .LVU511
	.uleb128 .LVU511
	.uleb128 0
.LLST50:
	.byte	0x6
	.quad	.LVL68
	.byte	0x4
	.uleb128 .LVL68-.LVL68
	.uleb128 .LVL69-1-.LVL68
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL69-1-.LVL68
	.uleb128 .LVL85-.LVL68
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL85-.LVL68
	.uleb128 .LVL86-.LVL68
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL86-.LVL68
	.uleb128 .LVL96-.LVL68
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL96-.LVL68
	.uleb128 .LVL140-.LVL68
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL140-.LVL68
	.uleb128 .LVL146-.LVL68
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL146-.LVL68
	.uleb128 .LVL155-.LVL68
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL155-.LVL68
	.uleb128 .LVL157-.LVL68
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL157-.LVL68
	.uleb128 .LFE35-.LVL68
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0
.LVUS51:
	.uleb128 .LVU281
	.uleb128 .LVU287
	.uleb128 .LVU325
	.uleb128 .LVU326
	.uleb128 .LVU506
	.uleb128 .LVU511
.LLST51:
	.byte	0x6
	.quad	.LVL70
	.byte	0x4
	.uleb128 .LVL70-.LVL70
	.uleb128 .LVL71-.LVL70
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL90-.LVL70
	.uleb128 .LVL90-.LVL70
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL155-.LVL70
	.uleb128 .LVL157-.LVL70
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS52:
	.uleb128 .LVU334
	.uleb128 .LVU482
	.uleb128 .LVU491
	.uleb128 .LVU494
	.uleb128 .LVU494
	.uleb128 .LVU506
	.uleb128 .LVU511
	.uleb128 0
.LLST52:
	.byte	0x6
	.quad	.LVL92
	.byte	0x4
	.uleb128 .LVL92-.LVL92
	.uleb128 .LVL140-.LVL92
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL145-.LVL92
	.uleb128 .LVL146-.LVL92
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL146-.LVL92
	.uleb128 .LVL155-.LVL92
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL157-.LVL92
	.uleb128 .LFE35-.LVL92
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS53:
	.uleb128 .LVU340
	.uleb128 .LVU344
	.uleb128 .LVU344
	.uleb128 .LVU347
	.uleb128 .LVU347
	.uleb128 .LVU386
	.uleb128 .LVU386
	.uleb128 .LVU482
	.uleb128 .LVU494
	.uleb128 .LVU506
	.uleb128 .LVU511
	.uleb128 0
.LLST53:
	.byte	0x6
	.quad	.LVL93
	.byte	0x4
	.uleb128 .LVL93-.LVL93
	.uleb128 .LVL95-.LVL93
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL95-.LVL93
	.uleb128 .LVL97-1-.LVL93
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL97-1-.LVL93
	.uleb128 .LVL107-.LVL93
	.uleb128 0x5
	.byte	0x73
	.sleb128 0
	.byte	0x12
	.byte	0x1e
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL107-.LVL93
	.uleb128 .LVL140-.LVL93
	.uleb128 0xb
	.byte	0x7d
	.sleb128 0
	.byte	0xc
	.long	0xffffffff
	.byte	0x1a
	.byte	0x12
	.byte	0x1e
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL146-.LVL93
	.uleb128 .LVL155-.LVL93
	.uleb128 0xb
	.byte	0x7d
	.sleb128 0
	.byte	0xc
	.long	0xffffffff
	.byte	0x1a
	.byte	0x12
	.byte	0x1e
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL157-.LVL93
	.uleb128 .LFE35-.LVL93
	.uleb128 0x5
	.byte	0x73
	.sleb128 0
	.byte	0x12
	.byte	0x1e
	.byte	0x9f
	.byte	0
.LVUS54:
	.uleb128 .LVU345
	.uleb128 .LVU347
	.uleb128 .LVU347
	.uleb128 .LVU390
	.uleb128 .LVU390
	.uleb128 .LVU433
	.uleb128 .LVU433
	.uleb128 .LVU434
	.uleb128 .LVU434
	.uleb128 .LVU438
	.uleb128 .LVU438
	.uleb128 .LVU441
	.uleb128 .LVU441
	.uleb128 .LVU482
	.uleb128 .LVU494
	.uleb128 .LVU501
	.uleb128 .LVU511
	.uleb128 0
.LLST54:
	.byte	0x6
	.quad	.LVL96
	.byte	0x4
	.uleb128 .LVL96-.LVL96
	.uleb128 .LVL97-1-.LVL96
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL97-1-.LVL96
	.uleb128 .LVL109-.LVL96
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL109-.LVL96
	.uleb128 .LVL121-.LVL96
	.uleb128 0x3
	.byte	0x91
	.sleb128 -264
	.byte	0x4
	.uleb128 .LVL121-.LVL96
	.uleb128 .LVL122-.LVL96
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL122-.LVL96
	.uleb128 .LVL125-.LVL96
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL125-.LVL96
	.uleb128 .LVL126-.LVL96
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL126-.LVL96
	.uleb128 .LVL140-.LVL96
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL146-.LVL96
	.uleb128 .LVL151-.LVL96
	.uleb128 0x3
	.byte	0x91
	.sleb128 -264
	.byte	0x4
	.uleb128 .LVL157-.LVL96
	.uleb128 .LFE35-.LVL96
	.uleb128 0x1
	.byte	0x5c
	.byte	0
.LVUS55:
	.uleb128 .LVU349
	.uleb128 .LVU351
	.uleb128 .LVU351
	.uleb128 .LVU434
	.uleb128 .LVU434
	.uleb128 .LVU437
	.uleb128 .LVU437
	.uleb128 .LVU438
	.uleb128 .LVU438
	.uleb128 .LVU442
	.uleb128 .LVU442
	.uleb128 .LVU482
	.uleb128 .LVU494
	.uleb128 .LVU506
	.uleb128 .LVU511
	.uleb128 0
.LLST55:
	.byte	0x6
	.quad	.LVL98
	.byte	0x4
	.uleb128 .LVL98-.LVL98
	.uleb128 .LVL99-1-.LVL98
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL99-1-.LVL98
	.uleb128 .LVL122-.LVL98
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL122-.LVL98
	.uleb128 .LVL124-.LVL98
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL124-.LVL98
	.uleb128 .LVL125-.LVL98
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL125-.LVL98
	.uleb128 .LVL126-.LVL98
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL126-.LVL98
	.uleb128 .LVL140-.LVL98
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL146-.LVL98
	.uleb128 .LVL155-.LVL98
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL157-.LVL98
	.uleb128 .LFE35-.LVL98
	.uleb128 0x1
	.byte	0x56
	.byte	0
.LVUS56:
	.uleb128 .LVU353
	.uleb128 .LVU355
	.uleb128 .LVU355
	.uleb128 .LVU482
	.uleb128 .LVU494
	.uleb128 .LVU506
	.uleb128 .LVU511
	.uleb128 0
.LLST56:
	.byte	0x6
	.quad	.LVL100
	.byte	0x4
	.uleb128 .LVL100-.LVL100
	.uleb128 .LVL101-.LVL100
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL101-.LVL100
	.uleb128 .LVL140-.LVL100
	.uleb128 0x1
	.byte	0x5f
	.byte	0x4
	.uleb128 .LVL146-.LVL100
	.uleb128 .LVL155-.LVL100
	.uleb128 0x1
	.byte	0x5f
	.byte	0x4
	.uleb128 .LVL157-.LVL100
	.uleb128 .LFE35-.LVL100
	.uleb128 0x1
	.byte	0x5f
	.byte	0
.LVUS57:
	.uleb128 .LVU419
	.uleb128 .LVU423
	.uleb128 .LVU423
	.uleb128 .LVU424
	.uleb128 .LVU424
	.uleb128 .LVU429
	.uleb128 .LVU429
	.uleb128 .LVU482
	.uleb128 .LVU494
	.uleb128 .LVU496
	.uleb128 .LVU496
	.uleb128 .LVU499
.LLST57:
	.byte	0x6
	.quad	.LVL117
	.byte	0x4
	.uleb128 .LVL117-.LVL117
	.uleb128 .LVL118-1-.LVL117
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL118-1-.LVL117
	.uleb128 .LVL119-.LVL117
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL119-.LVL117
	.uleb128 .LVL120-1-.LVL117
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL120-1-.LVL117
	.uleb128 .LVL140-.LVL117
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL146-.LVL117
	.uleb128 .LVL147-1-.LVL117
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL147-1-.LVL117
	.uleb128 .LVL149-.LVL117
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS77:
	.uleb128 .LVU433
	.uleb128 .LVU434
	.uleb128 .LVU434
	.uleb128 .LVU468
	.uleb128 .LVU468
	.uleb128 .LVU471
	.uleb128 .LVU471
	.uleb128 .LVU482
.LLST77:
	.byte	0x6
	.quad	.LVL121
	.byte	0x4
	.uleb128 .LVL121-.LVL121
	.uleb128 .LVL122-.LVL121
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL122-.LVL121
	.uleb128 .LVL133-.LVL121
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL133-.LVL121
	.uleb128 .LVL134-.LVL121
	.uleb128 0x3
	.byte	0x75
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL134-.LVL121
	.uleb128 .LVL140-.LVL121
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS79:
	.uleb128 .LVU434
	.uleb128 .LVU437
	.uleb128 .LVU437
	.uleb128 .LVU438
	.uleb128 .LVU440
	.uleb128 .LVU482
.LLST79:
	.byte	0x6
	.quad	.LVL122
	.byte	0x4
	.uleb128 .LVL122-.LVL122
	.uleb128 .LVL124-.LVL122
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL124-.LVL122
	.uleb128 .LVL125-.LVL122
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL126-.LVL122
	.uleb128 .LVL140-.LVL122
	.uleb128 0x1
	.byte	0x5c
	.byte	0
.LVUS81:
	.uleb128 .LVU456
	.uleb128 .LVU469
.LLST81:
	.byte	0x8
	.quad	.LVL129
	.uleb128 .LVL134-.LVL129
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS82:
	.uleb128 .LVU456
	.uleb128 .LVU468
	.uleb128 .LVU468
	.uleb128 .LVU469
.LLST82:
	.byte	0x6
	.quad	.LVL129
	.byte	0x4
	.uleb128 .LVL129-.LVL129
	.uleb128 .LVL133-.LVL129
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL133-.LVL129
	.uleb128 .LVL134-.LVL129
	.uleb128 0x3
	.byte	0x75
	.sleb128 -1
	.byte	0x9f
	.byte	0
.LVUS83:
	.uleb128 .LVU456
	.uleb128 .LVU469
.LLST83:
	.byte	0x8
	.quad	.LVL129
	.uleb128 .LVL134-.LVL129
	.uleb128 0x4
	.byte	0x91
	.sleb128 -224
	.byte	0x9f
	.byte	0
.LVUS84:
	.uleb128 .LVU460
	.uleb128 .LVU461
	.uleb128 .LVU461
	.uleb128 .LVU463
	.uleb128 .LVU463
	.uleb128 .LVU465
.LLST84:
	.byte	0x6
	.quad	.LVL130
	.byte	0x4
	.uleb128 .LVL130-.LVL130
	.uleb128 .LVL130-.LVL130
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL130-.LVL130
	.uleb128 .LVL131-.LVL130
	.uleb128 0xb
	.byte	0x7e
	.sleb128 0
	.byte	0x91
	.sleb128 0
	.byte	0x1c
	.byte	0x23
	.uleb128 0xd4
	.byte	0x32
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL131-.LVL130
	.uleb128 .LVL132-.LVL130
	.uleb128 0xb
	.byte	0x7e
	.sleb128 0
	.byte	0x91
	.sleb128 0
	.byte	0x1c
	.byte	0x23
	.uleb128 0xd0
	.byte	0x32
	.byte	0x25
	.byte	0x9f
	.byte	0
.LVUS59:
	.uleb128 .LVU282
	.uleb128 .LVU308
	.uleb128 .LVU315
	.uleb128 .LVU330
	.uleb128 .LVU330
	.uleb128 .LVU334
	.uleb128 .LVU482
	.uleb128 .LVU491
	.uleb128 .LVU506
	.uleb128 .LVU510
	.uleb128 .LVU510
	.uleb128 .LVU511
.LLST59:
	.byte	0x6
	.quad	.LVL70
	.byte	0x4
	.uleb128 .LVL70-.LVL70
	.uleb128 .LVL82-.LVL70
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL86-.LVL70
	.uleb128 .LVL91-.LVL70
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL91-.LVL70
	.uleb128 .LVL92-.LVL70
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL140-.LVL70
	.uleb128 .LVL145-.LVL70
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL155-.LVL70
	.uleb128 .LVL156-.LVL70
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL156-.LVL70
	.uleb128 .LVL157-.LVL70
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS60:
	.uleb128 .LVU282
	.uleb128 .LVU308
	.uleb128 .LVU315
	.uleb128 .LVU334
	.uleb128 .LVU482
	.uleb128 .LVU491
	.uleb128 .LVU506
	.uleb128 .LVU511
.LLST60:
	.byte	0x6
	.quad	.LVL70
	.byte	0x4
	.uleb128 .LVL70-.LVL70
	.uleb128 .LVL82-.LVL70
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL86-.LVL70
	.uleb128 .LVL92-.LVL70
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL140-.LVL70
	.uleb128 .LVL145-.LVL70
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL155-.LVL70
	.uleb128 .LVL157-.LVL70
	.uleb128 0x1
	.byte	0x5c
	.byte	0
.LVUS61:
	.uleb128 .LVU282
	.uleb128 .LVU291
	.uleb128 .LVU291
	.uleb128 .LVU292
	.uleb128 .LVU292
	.uleb128 .LVU308
	.uleb128 .LVU315
	.uleb128 .LVU334
	.uleb128 .LVU482
	.uleb128 .LVU491
	.uleb128 .LVU506
	.uleb128 .LVU511
.LLST61:
	.byte	0x6
	.quad	.LVL70
	.byte	0x4
	.uleb128 .LVL70-.LVL70
	.uleb128 .LVL72-.LVL70
	.uleb128 0x4
	.byte	0x91
	.sleb128 -232
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL72-.LVL70
	.uleb128 .LVL73-1-.LVL70
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL73-1-.LVL70
	.uleb128 .LVL82-.LVL70
	.uleb128 0x4
	.byte	0x91
	.sleb128 -232
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL86-.LVL70
	.uleb128 .LVL92-.LVL70
	.uleb128 0x4
	.byte	0x91
	.sleb128 -232
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL140-.LVL70
	.uleb128 .LVL145-.LVL70
	.uleb128 0x4
	.byte	0x91
	.sleb128 -232
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL155-.LVL70
	.uleb128 .LVL157-.LVL70
	.uleb128 0x4
	.byte	0x91
	.sleb128 -232
	.byte	0x9f
	.byte	0
.LVUS62:
	.uleb128 .LVU282
	.uleb128 .LVU306
	.uleb128 .LVU306
	.uleb128 .LVU307
	.uleb128 .LVU307
	.uleb128 .LVU308
	.uleb128 .LVU315
	.uleb128 .LVU334
	.uleb128 .LVU482
	.uleb128 .LVU491
	.uleb128 .LVU506
	.uleb128 .LVU511
.LLST62:
	.byte	0x6
	.quad	.LVL70
	.byte	0x4
	.uleb128 .LVL70-.LVL70
	.uleb128 .LVL80-.LVL70
	.uleb128 0x4
	.byte	0x91
	.sleb128 -228
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL80-.LVL70
	.uleb128 .LVL81-1-.LVL70
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL81-1-.LVL70
	.uleb128 .LVL82-.LVL70
	.uleb128 0x4
	.byte	0x91
	.sleb128 -228
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL86-.LVL70
	.uleb128 .LVL92-.LVL70
	.uleb128 0x4
	.byte	0x91
	.sleb128 -228
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL140-.LVL70
	.uleb128 .LVL145-.LVL70
	.uleb128 0x4
	.byte	0x91
	.sleb128 -228
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL155-.LVL70
	.uleb128 .LVL157-.LVL70
	.uleb128 0x4
	.byte	0x91
	.sleb128 -228
	.byte	0x9f
	.byte	0
.LVUS63:
	.uleb128 .LVU282
	.uleb128 .LVU308
	.uleb128 .LVU315
	.uleb128 .LVU334
	.uleb128 .LVU482
	.uleb128 .LVU491
	.uleb128 .LVU506
	.uleb128 .LVU511
.LLST63:
	.byte	0x6
	.quad	.LVL70
	.byte	0x4
	.uleb128 .LVL70-.LVL70
	.uleb128 .LVL82-.LVL70
	.uleb128 0x6
	.byte	0xa0
	.secrel32	.Ldebug_info0+1124
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL86-.LVL70
	.uleb128 .LVL92-.LVL70
	.uleb128 0x6
	.byte	0xa0
	.secrel32	.Ldebug_info0+1124
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL140-.LVL70
	.uleb128 .LVL145-.LVL70
	.uleb128 0x6
	.byte	0xa0
	.secrel32	.Ldebug_info0+1124
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL155-.LVL70
	.uleb128 .LVL157-.LVL70
	.uleb128 0x6
	.byte	0xa0
	.secrel32	.Ldebug_info0+1124
	.sleb128 0
	.byte	0
.LVUS65:
	.uleb128 .LVU285
	.uleb128 .LVU287
	.uleb128 .LVU287
	.uleb128 .LVU288
	.uleb128 .LVU288
	.uleb128 .LVU294
	.uleb128 .LVU294
	.uleb128 .LVU295
	.uleb128 .LVU295
	.uleb128 .LVU303
	.uleb128 .LVU303
	.uleb128 .LVU308
	.uleb128 .LVU315
	.uleb128 .LVU319
	.uleb128 .LVU319
	.uleb128 .LVU323
	.uleb128 .LVU323
	.uleb128 .LVU326
	.uleb128 .LVU482
	.uleb128 .LVU488
	.uleb128 .LVU506
	.uleb128 .LVU511
.LLST65:
	.byte	0x6
	.quad	.LVL70
	.byte	0x4
	.uleb128 .LVL70-.LVL70
	.uleb128 .LVL71-.LVL70
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL71-.LVL70
	.uleb128 .LVL71-.LVL70
	.uleb128 0x3
	.byte	0x73
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL71-.LVL70
	.uleb128 .LVL74-.LVL70
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL74-.LVL70
	.uleb128 .LVL75-.LVL70
	.uleb128 0x3
	.byte	0x73
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL75-.LVL70
	.uleb128 .LVL79-.LVL70
	.uleb128 0x3
	.byte	0x73
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL79-.LVL70
	.uleb128 .LVL82-.LVL70
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL86-.LVL70
	.uleb128 .LVL88-.LVL70
	.uleb128 0x3
	.byte	0x73
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL88-.LVL70
	.uleb128 .LVL89-.LVL70
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL89-.LVL70
	.uleb128 .LVL90-.LVL70
	.uleb128 0x3
	.byte	0x73
	.sleb128 -2
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL140-.LVL70
	.uleb128 .LVL143-.LVL70
	.uleb128 0x3
	.byte	0x73
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL155-.LVL70
	.uleb128 .LVL157-.LVL70
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0
.LVUS67:
	.uleb128 .LVU360
	.uleb128 .LVU368
	.uleb128 .LVU375
	.uleb128 .LVU382
.LLST67:
	.byte	0x6
	.quad	.LVL102
	.byte	0x4
	.uleb128 .LVL102-.LVL102
	.uleb128 .LVL103-.LVL102
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL105-.LVL102
	.uleb128 .LVL106-.LVL102
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS70:
	.uleb128 .LVU361
	.uleb128 .LVU376
.LLST70:
	.byte	0x8
	.quad	.LVL102
	.uleb128 .LVL105-.LVL102
	.uleb128 0x6
	.byte	0xa0
	.secrel32	.Ldebug_info0+2096
	.sleb128 0
	.byte	0
.LVUS71:
	.uleb128 .LVU363
	.uleb128 .LVU371
	.uleb128 .LVU371
	.uleb128 .LVU376
.LLST71:
	.byte	0x6
	.quad	.LVL102
	.byte	0x4
	.uleb128 .LVL102-.LVL102
	.uleb128 .LVL104-.LVL102
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL104-.LVL102
	.uleb128 .LVL105-.LVL102
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS73:
	.uleb128 .LVU382
	.uleb128 .LVU390
	.uleb128 .LVU415
	.uleb128 .LVU417
.LLST73:
	.byte	0x6
	.quad	.LVL106
	.byte	0x4
	.uleb128 .LVL106-.LVL106
	.uleb128 .LVL109-.LVL106
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL114-.LVL106
	.uleb128 .LVL115-.LVL106
	.uleb128 0x1
	.byte	0x59
	.byte	0
.LVUS75:
	.uleb128 .LVU388
	.uleb128 .LVU390
	.uleb128 .LVU401
	.uleb128 .LVU410
	.uleb128 .LVU410
	.uleb128 .LVU412
	.uleb128 .LVU412
	.uleb128 .LVU413
.LLST75:
	.byte	0x6
	.quad	.LVL108
	.byte	0x4
	.uleb128 .LVL108-.LVL108
	.uleb128 .LVL109-.LVL108
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL110-.LVL108
	.uleb128 .LVL111-.LVL108
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL111-.LVL108
	.uleb128 .LVL112-.LVL108
	.uleb128 0x3
	.byte	0x70
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL112-.LVL108
	.uleb128 .LVL113-.LVL108
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS37:
	.uleb128 0
	.uleb128 .LVU150
	.uleb128 .LVU150
	.uleb128 .LVU165
	.uleb128 .LVU165
	.uleb128 .LVU168
	.uleb128 .LVU168
	.uleb128 0
.LLST37:
	.byte	0x6
	.quad	.LVL46
	.byte	0x4
	.uleb128 .LVL46-.LVL46
	.uleb128 .LVL47-1-.LVL46
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL47-1-.LVL46
	.uleb128 .LVL51-.LVL46
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL51-.LVL46
	.uleb128 .LVL54-.LVL46
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL54-.LVL46
	.uleb128 .LFE33-.LVL46
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS38:
	.uleb128 0
	.uleb128 .LVU150
	.uleb128 .LVU150
	.uleb128 .LVU166
	.uleb128 .LVU166
	.uleb128 .LVU168
	.uleb128 .LVU168
	.uleb128 0
.LLST38:
	.byte	0x6
	.quad	.LVL46
	.byte	0x4
	.uleb128 .LVL46-.LVL46
	.uleb128 .LVL47-1-.LVL46
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL47-1-.LVL46
	.uleb128 .LVL52-.LVL46
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL52-.LVL46
	.uleb128 .LVL54-.LVL46
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL54-.LVL46
	.uleb128 .LFE33-.LVL46
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS39:
	.uleb128 .LVU154
	.uleb128 .LVU156
	.uleb128 .LVU156
	.uleb128 .LVU167
	.uleb128 .LVU168
	.uleb128 0
.LLST39:
	.byte	0x6
	.quad	.LVL49
	.byte	0x4
	.uleb128 .LVL49-.LVL49
	.uleb128 .LVL50-1-.LVL49
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL50-1-.LVL49
	.uleb128 .LVL53-.LVL49
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL54-.LVL49
	.uleb128 .LFE33-.LVL49
	.uleb128 0x1
	.byte	0x56
	.byte	0
.LVUS35:
	.uleb128 0
	.uleb128 .LVU135
	.uleb128 .LVU135
	.uleb128 .LVU140
	.uleb128 .LVU140
	.uleb128 .LVU141
	.uleb128 .LVU141
	.uleb128 0
.LLST35:
	.byte	0x6
	.quad	.LVL38
	.byte	0x4
	.uleb128 .LVL38-.LVL38
	.uleb128 .LVL40-1-.LVL38
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL40-1-.LVL38
	.uleb128 .LVL44-.LVL38
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL44-.LVL38
	.uleb128 .LVL45-1-.LVL38
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL45-1-.LVL38
	.uleb128 .LFE32-.LVL38
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS36:
	.uleb128 0
	.uleb128 .LVU134
	.uleb128 .LVU134
	.uleb128 .LVU135
	.uleb128 .LVU135
	.uleb128 0
.LLST36:
	.byte	0x6
	.quad	.LVL38
	.byte	0x4
	.uleb128 .LVL38-.LVL38
	.uleb128 .LVL39-.LVL38
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL39-.LVL38
	.uleb128 .LVL40-1-.LVL38
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL40-1-.LVL38
	.uleb128 .LFE32-.LVL38
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0
.LVUS40:
	.uleb128 0
	.uleb128 .LVU184
	.uleb128 .LVU184
	.uleb128 0
.LLST40:
	.byte	0x6
	.quad	.LVL55
	.byte	0x4
	.uleb128 .LVL55-.LVL55
	.uleb128 .LVL57-.LVL55
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL57-.LVL55
	.uleb128 .LFE30-.LVL55
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS41:
	.uleb128 0
	.uleb128 .LVU184
	.uleb128 .LVU184
	.uleb128 0
.LLST41:
	.byte	0x6
	.quad	.LVL55
	.byte	0x4
	.uleb128 .LVL55-.LVL55
	.uleb128 .LVL57-.LVL55
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL57-.LVL55
	.uleb128 .LFE30-.LVL55
	.uleb128 0x3
	.byte	0x7a
	.sleb128 1
	.byte	0x9f
	.byte	0
.LVUS42:
	.uleb128 0
	.uleb128 .LVU193
	.uleb128 .LVU193
	.uleb128 .LVU196
	.uleb128 .LVU196
	.uleb128 0
.LLST42:
	.byte	0x6
	.quad	.LVL55
	.byte	0x4
	.uleb128 .LVL55-.LVL55
	.uleb128 .LVL60-.LVL55
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL60-.LVL55
	.uleb128 .LVL61-.LVL55
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL61-.LVL55
	.uleb128 .LFE30-.LVL55
	.uleb128 0x1
	.byte	0x58
	.byte	0
.LVUS44:
	.uleb128 .LVU176
	.uleb128 .LVU184
	.uleb128 .LVU184
	.uleb128 .LVU227
	.uleb128 .LVU227
	.uleb128 .LVU228
	.uleb128 .LVU228
	.uleb128 .LVU229
	.uleb128 .LVU231
	.uleb128 0
.LLST44:
	.byte	0x6
	.quad	.LVL56
	.byte	0x4
	.uleb128 .LVL56-.LVL56
	.uleb128 .LVL57-.LVL56
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL57-.LVL56
	.uleb128 .LVL64-.LVL56
	.uleb128 0x1
	.byte	0x5b
	.byte	0x4
	.uleb128 .LVL64-.LVL56
	.uleb128 .LVL65-.LVL56
	.uleb128 0x3
	.byte	0x7b
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL65-.LVL56
	.uleb128 .LVL66-.LVL56
	.uleb128 0x1
	.byte	0x5b
	.byte	0x4
	.uleb128 .LVL67-.LVL56
	.uleb128 .LFE30-.LVL56
	.uleb128 0x1
	.byte	0x5b
	.byte	0
.LVUS46:
	.uleb128 .LVU184
	.uleb128 .LVU188
	.uleb128 .LVU188
	.uleb128 .LVU223
	.uleb128 .LVU223
	.uleb128 .LVU225
	.uleb128 .LVU225
	.uleb128 .LVU229
	.uleb128 .LVU231
	.uleb128 0
.LLST46:
	.byte	0x6
	.quad	.LVL57
	.byte	0x4
	.uleb128 .LVL57-.LVL57
	.uleb128 .LVL58-.LVL57
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL58-.LVL57
	.uleb128 .LVL62-.LVL57
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL62-.LVL57
	.uleb128 .LVL63-.LVL57
	.uleb128 0x3
	.byte	0x71
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL63-.LVL57
	.uleb128 .LVL66-.LVL57
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL67-.LVL57
	.uleb128 .LFE30-.LVL57
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS48:
	.uleb128 .LVU190
	.uleb128 .LVU229
	.uleb128 .LVU231
	.uleb128 0
.LLST48:
	.byte	0x6
	.quad	.LVL59
	.byte	0x4
	.uleb128 .LVL59-.LVL59
	.uleb128 .LVL66-.LVL59
	.uleb128 0x1
	.byte	0x61
	.byte	0x4
	.uleb128 .LVL67-.LVL59
	.uleb128 .LFE30-.LVL59
	.uleb128 0x1
	.byte	0x61
	.byte	0
.LVUS26:
	.uleb128 0
	.uleb128 .LVU108
	.uleb128 .LVU108
	.uleb128 .LVU109
	.uleb128 .LVU109
	.uleb128 .LVU126
	.uleb128 .LVU126
	.uleb128 0
.LLST26:
	.byte	0x6
	.quad	.LVL25
	.byte	0x4
	.uleb128 .LVL25-.LVL25
	.uleb128 .LVL27-.LVL25
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL27-.LVL25
	.uleb128 .LVL28-.LVL25
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL28-.LVL25
	.uleb128 .LVL37-.LVL25
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL37-.LVL25
	.uleb128 .LFE29-.LVL25
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS27:
	.uleb128 0
	.uleb128 .LVU109
	.uleb128 .LVU109
	.uleb128 .LVU126
	.uleb128 .LVU126
	.uleb128 0
.LLST27:
	.byte	0x6
	.quad	.LVL25
	.byte	0x4
	.uleb128 .LVL25-.LVL25
	.uleb128 .LVL28-.LVL25
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL28-.LVL25
	.uleb128 .LVL37-.LVL25
	.uleb128 0x3
	.byte	0x78
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL37-.LVL25
	.uleb128 .LFE29-.LVL25
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS28:
	.uleb128 .LVU100
	.uleb128 .LVU109
	.uleb128 .LVU109
	.uleb128 .LVU126
	.uleb128 .LVU126
	.uleb128 0
.LLST28:
	.byte	0x6
	.quad	.LVL26
	.byte	0x4
	.uleb128 .LVL26-.LVL26
	.uleb128 .LVL28-.LVL26
	.uleb128 0x6
	.byte	0x9e
	.uleb128 0x4
	.long	0
	.byte	0x4
	.uleb128 .LVL28-.LVL26
	.uleb128 .LVL37-.LVL26
	.uleb128 0x1
	.byte	0x61
	.byte	0x4
	.uleb128 .LVL37-.LVL26
	.uleb128 .LFE29-.LVL26
	.uleb128 0x6
	.byte	0x9e
	.uleb128 0x4
	.long	0
	.byte	0
.LVUS30:
	.uleb128 .LVU100
	.uleb128 .LVU109
	.uleb128 .LVU109
	.uleb128 .LVU123
	.uleb128 .LVU123
	.uleb128 .LVU124
	.uleb128 .LVU124
	.uleb128 .LVU126
	.uleb128 .LVU126
	.uleb128 0
.LLST30:
	.byte	0x6
	.quad	.LVL26
	.byte	0x4
	.uleb128 .LVL26-.LVL26
	.uleb128 .LVL28-.LVL26
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL28-.LVL26
	.uleb128 .LVL35-.LVL26
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL35-.LVL26
	.uleb128 .LVL36-.LVL26
	.uleb128 0x3
	.byte	0x79
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL36-.LVL26
	.uleb128 .LVL37-.LVL26
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL37-.LVL26
	.uleb128 .LFE29-.LVL26
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0
.LVUS32:
	.uleb128 .LVU109
	.uleb128 .LVU113
	.uleb128 .LVU114
	.uleb128 .LVU118
	.uleb128 .LVU118
	.uleb128 .LVU121
	.uleb128 .LVU121
	.uleb128 .LVU126
.LLST32:
	.byte	0x6
	.quad	.LVL28
	.byte	0x4
	.uleb128 .LVL28-.LVL28
	.uleb128 .LVL29-.LVL28
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL30-.LVL28
	.uleb128 .LVL32-.LVL28
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL32-.LVL28
	.uleb128 .LVL34-.LVL28
	.uleb128 0x3
	.byte	0x70
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL34-.LVL28
	.uleb128 .LVL37-.LVL28
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS34:
	.uleb128 .LVU116
	.uleb128 .LVU119
.LLST34:
	.byte	0x8
	.quad	.LVL31
	.uleb128 .LVL33-.LVL31
	.uleb128 0x1
	.byte	0x62
	.byte	0
.LVUS19:
	.uleb128 0
	.uleb128 .LVU75
	.uleb128 .LVU75
	.uleb128 .LVU76
	.uleb128 .LVU76
	.uleb128 .LVU92
	.uleb128 .LVU92
	.uleb128 0
.LLST19:
	.byte	0x6
	.quad	.LVL14
	.byte	0x4
	.uleb128 .LVL14-.LVL14
	.uleb128 .LVL16-.LVL14
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL16-.LVL14
	.uleb128 .LVL17-.LVL14
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL17-.LVL14
	.uleb128 .LVL24-.LVL14
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL24-.LVL14
	.uleb128 .LFE28-.LVL14
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS20:
	.uleb128 0
	.uleb128 .LVU76
	.uleb128 .LVU76
	.uleb128 .LVU92
	.uleb128 .LVU92
	.uleb128 0
.LLST20:
	.byte	0x6
	.quad	.LVL14
	.byte	0x4
	.uleb128 .LVL14-.LVL14
	.uleb128 .LVL17-.LVL14
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL17-.LVL14
	.uleb128 .LVL24-.LVL14
	.uleb128 0x3
	.byte	0x78
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL24-.LVL14
	.uleb128 .LFE28-.LVL14
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS21:
	.uleb128 .LVU67
	.uleb128 .LVU76
	.uleb128 .LVU76
	.uleb128 .LVU92
	.uleb128 .LVU92
	.uleb128 0
.LLST21:
	.byte	0x6
	.quad	.LVL15
	.byte	0x4
	.uleb128 .LVL15-.LVL15
	.uleb128 .LVL17-.LVL15
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0
	.byte	0x4
	.uleb128 .LVL17-.LVL15
	.uleb128 .LVL24-.LVL15
	.uleb128 0x1
	.byte	0x61
	.byte	0x4
	.uleb128 .LVL24-.LVL15
	.uleb128 .LFE28-.LVL15
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0
	.byte	0
.LVUS23:
	.uleb128 .LVU67
	.uleb128 .LVU76
	.uleb128 .LVU76
	.uleb128 .LVU89
	.uleb128 .LVU89
	.uleb128 .LVU90
	.uleb128 .LVU90
	.uleb128 .LVU92
	.uleb128 .LVU92
	.uleb128 0
.LLST23:
	.byte	0x6
	.quad	.LVL15
	.byte	0x4
	.uleb128 .LVL15-.LVL15
	.uleb128 .LVL17-.LVL15
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL17-.LVL15
	.uleb128 .LVL22-.LVL15
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL22-.LVL15
	.uleb128 .LVL23-.LVL15
	.uleb128 0x3
	.byte	0x79
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL23-.LVL15
	.uleb128 .LVL24-.LVL15
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL24-.LVL15
	.uleb128 .LFE28-.LVL15
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0
.LVUS25:
	.uleb128 .LVU76
	.uleb128 .LVU79
	.uleb128 .LVU80
	.uleb128 .LVU83
	.uleb128 .LVU83
	.uleb128 .LVU87
	.uleb128 .LVU87
	.uleb128 .LVU92
.LLST25:
	.byte	0x6
	.quad	.LVL17
	.byte	0x4
	.uleb128 .LVL17-.LVL17
	.uleb128 .LVL18-.LVL17
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL19-.LVL17
	.uleb128 .LVL20-.LVL17
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL20-.LVL17
	.uleb128 .LVL21-.LVL17
	.uleb128 0x3
	.byte	0x70
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL21-.LVL17
	.uleb128 .LVL24-.LVL17
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS0:
	.uleb128 0
	.uleb128 .LVU12
	.uleb128 .LVU12
	.uleb128 .LVU13
	.uleb128 .LVU13
	.uleb128 0
.LLST0:
	.byte	0x6
	.quad	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL3-.LVL0
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL3-.LVL0
	.uleb128 .LVL4-.LVL0
	.uleb128 0x1
	.byte	0x5a
	.byte	0x4
	.uleb128 .LVL4-.LVL0
	.uleb128 .LFE27-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS1:
	.uleb128 0
	.uleb128 .LVU13
	.uleb128 .LVU13
	.uleb128 0
.LLST1:
	.byte	0x6
	.quad	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL4-.LVL0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL4-.LVL0
	.uleb128 .LFE27-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0
.LVUS2:
	.uleb128 0
	.uleb128 .LVU13
	.uleb128 .LVU13
	.uleb128 0
.LLST2:
	.byte	0x6
	.quad	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL4-.LVL0
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL4-.LVL0
	.uleb128 .LFE27-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0
.LVUS3:
	.uleb128 0
	.uleb128 .LVU11
	.uleb128 .LVU11
	.uleb128 .LVU61
	.uleb128 .LVU61
	.uleb128 0
.LLST3:
	.byte	0x6
	.quad	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL2-.LVL0
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL2-.LVL0
	.uleb128 .LVL13-.LVL0
	.uleb128 0x3
	.byte	0x7c
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL13-.LVL0
	.uleb128 .LFE27-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x59
	.byte	0x9f
	.byte	0
.LVUS5:
	.uleb128 .LVU4
	.uleb128 .LVU13
	.uleb128 .LVU13
	.uleb128 .LVU59
.LLST5:
	.byte	0x6
	.quad	.LVL1
	.byte	0x4
	.uleb128 .LVL1-.LVL1
	.uleb128 .LVL4-.LVL1
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL4-.LVL1
	.uleb128 .LVL12-.LVL1
	.uleb128 0x1
	.byte	0x56
	.byte	0
.LVUS7:
	.uleb128 .LVU13
	.uleb128 .LVU15
	.uleb128 .LVU15
	.uleb128 .LVU55
	.uleb128 .LVU55
	.uleb128 .LVU56
	.uleb128 .LVU56
	.uleb128 .LVU59
.LLST7:
	.byte	0x6
	.quad	.LVL4
	.byte	0x4
	.uleb128 .LVL4-.LVL4
	.uleb128 .LVL5-.LVL4
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL5-.LVL4
	.uleb128 .LVL9-.LVL4
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL9-.LVL4
	.uleb128 .LVL10-.LVL4
	.uleb128 0x3
	.byte	0x70
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL10-.LVL4
	.uleb128 .LVL12-.LVL4
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS9:
	.uleb128 .LVU18
	.uleb128 .LVU45
	.uleb128 .LVU45
	.uleb128 .LVU53
.LLST9:
	.byte	0x6
	.quad	.LVL6
	.byte	0x4
	.uleb128 .LVL6-.LVL6
	.uleb128 .LVL8-.LVL6
	.uleb128 0x1
	.byte	0x62
	.byte	0x4
	.uleb128 .LVL8-.LVL6
	.uleb128 .LVL9-.LVL6
	.uleb128 0x7
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x24
	.byte	0x72
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS10:
	.uleb128 .LVU19
	.uleb128 .LVU53
.LLST10:
	.byte	0x8
	.quad	.LVL6
	.uleb128 .LVL9-.LVL6
	.uleb128 0x7
	.byte	0x70
	.sleb128 -1
	.byte	0x32
	.byte	0x24
	.byte	0x72
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS11:
	.uleb128 .LVU20
	.uleb128 .LVU53
.LLST11:
	.byte	0x8
	.quad	.LVL6
	.uleb128 .LVL9-.LVL6
	.uleb128 0x7
	.byte	0x70
	.sleb128 1
	.byte	0x32
	.byte	0x24
	.byte	0x72
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS12:
	.uleb128 .LVU21
	.uleb128 .LVU53
.LLST12:
	.byte	0x8
	.quad	.LVL6
	.uleb128 .LVL9-.LVL6
	.uleb128 0x7
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x24
	.byte	0x78
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS13:
	.uleb128 .LVU22
	.uleb128 .LVU53
.LLST13:
	.byte	0x8
	.quad	.LVL6
	.uleb128 .LVL9-.LVL6
	.uleb128 0x7
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x24
	.byte	0x73
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS14:
	.uleb128 .LVU23
	.uleb128 .LVU45
	.uleb128 .LVU45
	.uleb128 .LVU53
.LLST14:
	.byte	0x6
	.quad	.LVL6
	.byte	0x4
	.uleb128 .LVL6-.LVL6
	.uleb128 .LVL8-.LVL6
	.uleb128 0x17
	.byte	0x70
	.sleb128 -1
	.byte	0x32
	.byte	0x24
	.byte	0x72
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0xa5
	.uleb128 0x12
	.uleb128 0x6a
	.byte	0x22
	.byte	0xa4
	.uleb128 0x6a
	.byte	0x4
	.long	0x3f000000
	.byte	0x1e
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL8-.LVL6
	.uleb128 .LVL9-.LVL6
	.uleb128 0x1e
	.byte	0x70
	.sleb128 -1
	.byte	0x32
	.byte	0x24
	.byte	0x72
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x24
	.byte	0x72
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0x22
	.byte	0xa4
	.uleb128 0x6a
	.byte	0x4
	.long	0x3f000000
	.byte	0x1e
	.byte	0x9f
	.byte	0
.LVUS15:
	.uleb128 .LVU24
	.uleb128 .LVU45
	.uleb128 .LVU45
	.uleb128 .LVU53
.LLST15:
	.byte	0x6
	.quad	.LVL6
	.byte	0x4
	.uleb128 .LVL6-.LVL6
	.uleb128 .LVL8-.LVL6
	.uleb128 0x17
	.byte	0x70
	.sleb128 1
	.byte	0x32
	.byte	0x24
	.byte	0x72
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0xa5
	.uleb128 0x12
	.uleb128 0x6a
	.byte	0x22
	.byte	0xa4
	.uleb128 0x6a
	.byte	0x4
	.long	0x3f000000
	.byte	0x1e
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL8-.LVL6
	.uleb128 .LVL9-.LVL6
	.uleb128 0x1e
	.byte	0x70
	.sleb128 1
	.byte	0x32
	.byte	0x24
	.byte	0x72
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x24
	.byte	0x72
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0x22
	.byte	0xa4
	.uleb128 0x6a
	.byte	0x4
	.long	0x3f000000
	.byte	0x1e
	.byte	0x9f
	.byte	0
.LVUS16:
	.uleb128 .LVU25
	.uleb128 .LVU45
	.uleb128 .LVU45
	.uleb128 .LVU53
.LLST16:
	.byte	0x6
	.quad	.LVL6
	.byte	0x4
	.uleb128 .LVL6-.LVL6
	.uleb128 .LVL8-.LVL6
	.uleb128 0x17
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x24
	.byte	0x78
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0xa5
	.uleb128 0x12
	.uleb128 0x6a
	.byte	0x22
	.byte	0xa4
	.uleb128 0x6a
	.byte	0x4
	.long	0x3f000000
	.byte	0x1e
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL8-.LVL6
	.uleb128 .LVL9-.LVL6
	.uleb128 0x1e
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x24
	.byte	0x78
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x24
	.byte	0x72
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0x22
	.byte	0xa4
	.uleb128 0x6a
	.byte	0x4
	.long	0x3f000000
	.byte	0x1e
	.byte	0x9f
	.byte	0
.LVUS17:
	.uleb128 .LVU26
	.uleb128 .LVU45
	.uleb128 .LVU45
	.uleb128 .LVU53
.LLST17:
	.byte	0x6
	.quad	.LVL6
	.byte	0x4
	.uleb128 .LVL6-.LVL6
	.uleb128 .LVL8-.LVL6
	.uleb128 0x17
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x24
	.byte	0x73
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0xa5
	.uleb128 0x12
	.uleb128 0x6a
	.byte	0x22
	.byte	0xa4
	.uleb128 0x6a
	.byte	0x4
	.long	0x3f000000
	.byte	0x1e
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL8-.LVL6
	.uleb128 .LVL9-.LVL6
	.uleb128 0x1e
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x24
	.byte	0x73
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x24
	.byte	0x72
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0x22
	.byte	0xa4
	.uleb128 0x6a
	.byte	0x4
	.long	0x3f000000
	.byte	0x1e
	.byte	0x9f
	.byte	0
.LVUS18:
	.uleb128 .LVU29
	.uleb128 .LVU59
.LLST18:
	.byte	0x8
	.quad	.LVL7
	.uleb128 .LVL12-.LVL7
	.uleb128 0x1
	.byte	0x63
	.byte	0
.Ldebug_loc3:
	.section	.debug_aranges,"dr"
	.long	0x3c
	.word	0x2
	.secrel32	.Ldebug_info0
	.byte	0x8
	.byte	0
	.word	0
	.word	0
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.quad	.LFB35
	.quad	.LFE35-.LFB35
	.quad	0
	.quad	0
	.section	.debug_rnglists,"dr"
.Ldebug_ranges0:
	.long	.Ldebug_ranges3-.Ldebug_ranges2
.Ldebug_ranges2:
	.word	0x5
	.byte	0x8
	.byte	0
	.long	0
.LLRL4:
	.byte	0x5
	.quad	.LBB5
	.byte	0x4
	.uleb128 .LBB5-.LBB5
	.uleb128 .LBE5-.LBB5
	.byte	0x4
	.uleb128 .LBB11-.LBB5
	.uleb128 .LBE11-.LBB5
	.byte	0x4
	.uleb128 .LBB12-.LBB5
	.uleb128 .LBE12-.LBB5
	.byte	0
.LLRL6:
	.byte	0x5
	.quad	.LBB6
	.byte	0x4
	.uleb128 .LBB6-.LBB6
	.uleb128 .LBE6-.LBB6
	.byte	0x4
	.uleb128 .LBB9-.LBB6
	.uleb128 .LBE9-.LBB6
	.byte	0x4
	.uleb128 .LBB10-.LBB6
	.uleb128 .LBE10-.LBB6
	.byte	0
.LLRL8:
	.byte	0x5
	.quad	.LBB7
	.byte	0x4
	.uleb128 .LBB7-.LBB7
	.uleb128 .LBE7-.LBB7
	.byte	0x4
	.uleb128 .LBB8-.LBB7
	.uleb128 .LBE8-.LBB7
	.byte	0
.LLRL22:
	.byte	0x5
	.quad	.LBB13
	.byte	0x4
	.uleb128 .LBB13-.LBB13
	.uleb128 .LBE13-.LBB13
	.byte	0x4
	.uleb128 .LBB17-.LBB13
	.uleb128 .LBE17-.LBB13
	.byte	0x4
	.uleb128 .LBB18-.LBB13
	.uleb128 .LBE18-.LBB13
	.byte	0x4
	.uleb128 .LBB19-.LBB13
	.uleb128 .LBE19-.LBB13
	.byte	0
.LLRL24:
	.byte	0x5
	.quad	.LBB14
	.byte	0x4
	.uleb128 .LBB14-.LBB14
	.uleb128 .LBE14-.LBB14
	.byte	0x4
	.uleb128 .LBB15-.LBB14
	.uleb128 .LBE15-.LBB14
	.byte	0x4
	.uleb128 .LBB16-.LBB14
	.uleb128 .LBE16-.LBB14
	.byte	0
.LLRL29:
	.byte	0x5
	.quad	.LBB20
	.byte	0x4
	.uleb128 .LBB20-.LBB20
	.uleb128 .LBE20-.LBB20
	.byte	0x4
	.uleb128 .LBB27-.LBB20
	.uleb128 .LBE27-.LBB20
	.byte	0x4
	.uleb128 .LBB28-.LBB20
	.uleb128 .LBE28-.LBB20
	.byte	0x4
	.uleb128 .LBB29-.LBB20
	.uleb128 .LBE29-.LBB20
	.byte	0
.LLRL31:
	.byte	0x5
	.quad	.LBB21
	.byte	0x4
	.uleb128 .LBB21-.LBB21
	.uleb128 .LBE21-.LBB21
	.byte	0x4
	.uleb128 .LBB25-.LBB21
	.uleb128 .LBE25-.LBB21
	.byte	0x4
	.uleb128 .LBB26-.LBB21
	.uleb128 .LBE26-.LBB21
	.byte	0
.LLRL33:
	.byte	0x5
	.quad	.LBB22
	.byte	0x4
	.uleb128 .LBB22-.LBB22
	.uleb128 .LBE22-.LBB22
	.byte	0x4
	.uleb128 .LBB23-.LBB22
	.uleb128 .LBE23-.LBB22
	.byte	0x4
	.uleb128 .LBB24-.LBB22
	.uleb128 .LBE24-.LBB22
	.byte	0
.LLRL43:
	.byte	0x5
	.quad	.LBB30
	.byte	0x4
	.uleb128 .LBB30-.LBB30
	.uleb128 .LBE30-.LBB30
	.byte	0x4
	.uleb128 .LBB38-.LBB30
	.uleb128 .LBE38-.LBB30
	.byte	0x4
	.uleb128 .LBB39-.LBB30
	.uleb128 .LBE39-.LBB30
	.byte	0x4
	.uleb128 .LBB40-.LBB30
	.uleb128 .LBE40-.LBB30
	.byte	0
.LLRL45:
	.byte	0x5
	.quad	.LBB31
	.byte	0x4
	.uleb128 .LBB31-.LBB31
	.uleb128 .LBE31-.LBB31
	.byte	0x4
	.uleb128 .LBB36-.LBB31
	.uleb128 .LBE36-.LBB31
	.byte	0x4
	.uleb128 .LBB37-.LBB31
	.uleb128 .LBE37-.LBB31
	.byte	0
.LLRL47:
	.byte	0x5
	.quad	.LBB32
	.byte	0x4
	.uleb128 .LBB32-.LBB32
	.uleb128 .LBE32-.LBB32
	.byte	0x4
	.uleb128 .LBB33-.LBB32
	.uleb128 .LBE33-.LBB32
	.byte	0x4
	.uleb128 .LBB34-.LBB32
	.uleb128 .LBE34-.LBB32
	.byte	0x4
	.uleb128 .LBB35-.LBB32
	.uleb128 .LBE35-.LBB32
	.byte	0
.LLRL58:
	.byte	0x5
	.quad	.LBB59
	.byte	0x4
	.uleb128 .LBB59-.LBB59
	.uleb128 .LBE59-.LBB59
	.byte	0x4
	.uleb128 .LBB70-.LBB59
	.uleb128 .LBE70-.LBB59
	.byte	0x4
	.uleb128 .LBB71-.LBB59
	.uleb128 .LBE71-.LBB59
	.byte	0x4
	.uleb128 .LBB98-.LBB59
	.uleb128 .LBE98-.LBB59
	.byte	0x4
	.uleb128 .LBB99-.LBB59
	.uleb128 .LBE99-.LBB59
	.byte	0x4
	.uleb128 .LBB100-.LBB59
	.uleb128 .LBE100-.LBB59
	.byte	0
.LLRL64:
	.byte	0x5
	.quad	.LBB61
	.byte	0x4
	.uleb128 .LBB61-.LBB61
	.uleb128 .LBE61-.LBB61
	.byte	0x4
	.uleb128 .LBB62-.LBB61
	.uleb128 .LBE62-.LBB61
	.byte	0x4
	.uleb128 .LBB63-.LBB61
	.uleb128 .LBE63-.LBB61
	.byte	0x4
	.uleb128 .LBB64-.LBB61
	.uleb128 .LBE64-.LBB61
	.byte	0
.LLRL66:
	.byte	0x5
	.quad	.LBB72
	.byte	0x4
	.uleb128 .LBB72-.LBB72
	.uleb128 .LBE72-.LBB72
	.byte	0x4
	.uleb128 .LBB87-.LBB72
	.uleb128 .LBE87-.LBB72
	.byte	0
.LLRL68:
	.byte	0x5
	.quad	.LBB74
	.byte	0x4
	.uleb128 .LBB74-.LBB74
	.uleb128 .LBE74-.LBB74
	.byte	0x4
	.uleb128 .LBB79-.LBB74
	.uleb128 .LBE79-.LBB74
	.byte	0x4
	.uleb128 .LBB80-.LBB74
	.uleb128 .LBE80-.LBB74
	.byte	0
.LLRL69:
	.byte	0x5
	.quad	.LBB75
	.byte	0x4
	.uleb128 .LBB75-.LBB75
	.uleb128 .LBE75-.LBB75
	.byte	0x4
	.uleb128 .LBB78-.LBB75
	.uleb128 .LBE78-.LBB75
	.byte	0
.LLRL72:
	.byte	0x5
	.quad	.LBB82
	.byte	0x4
	.uleb128 .LBB82-.LBB82
	.uleb128 .LBE82-.LBB82
	.byte	0x4
	.uleb128 .LBB88-.LBB82
	.uleb128 .LBE88-.LBB82
	.byte	0
.LLRL74:
	.byte	0x5
	.quad	.LBB84
	.byte	0x4
	.uleb128 .LBB84-.LBB84
	.uleb128 .LBE84-.LBB84
	.byte	0x4
	.uleb128 .LBB85-.LBB84
	.uleb128 .LBE85-.LBB84
	.byte	0
.LLRL76:
	.byte	0x5
	.quad	.LBB89
	.byte	0x4
	.uleb128 .LBB89-.LBB89
	.uleb128 .LBE89-.LBB89
	.byte	0x4
	.uleb128 .LBB97-.LBB89
	.uleb128 .LBE97-.LBB89
	.byte	0
.LLRL78:
	.byte	0x5
	.quad	.LBB90
	.byte	0x4
	.uleb128 .LBB90-.LBB90
	.uleb128 .LBE90-.LBB90
	.byte	0x4
	.uleb128 .LBB96-.LBB90
	.uleb128 .LBE96-.LBB90
	.byte	0
.LLRL80:
	.byte	0x5
	.quad	.LBB91
	.byte	0x4
	.uleb128 .LBB91-.LBB91
	.uleb128 .LBE91-.LBB91
	.byte	0x4
	.uleb128 .LBB95-.LBB91
	.uleb128 .LBE95-.LBB91
	.byte	0
.LLRL85:
	.byte	0x7
	.quad	.Ltext0
	.uleb128 .Letext0-.Ltext0
	.byte	0x7
	.quad	.LFB35
	.uleb128 .LFE35-.LFB35
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"dr"
.Ldebug_line0:
	.section	.debug_str,"dr"
.LASF2:
	.ascii "out_path\0"
	.section	.debug_line_str,"dr"
.LASF0:
	.ascii "steps/v4_alpha.c\0"
.LASF1:
	.ascii "C:\\Users\\serge\\OneDrive\\\320\224\320\276\320\272\321\203\320\274\320\265\320\275\321\202\321\213\\\320\237\321\200\320\276\320\265\320\272\321\202 \320\277\320\276 \321\203\320\274\320\276\320\273\321\207\320\260\320\275\320\270\321\216\\05-profiling\0"
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (GNU) 16.2.0"
	.def	"fwrite";	.scl	2;	.type	32;	.endef
	.def	"strtol";	.scl	2;	.type	32;	.endef
	.def	"strcmp";	.scl	2;	.type	32;	.endef
	.def	"calloc";	.scl	2;	.type	32;	.endef
	.def	"malloc";	.scl	2;	.type	32;	.endef
	.def	"fopen";	.scl	2;	.type	32;	.endef
	.def	"fputc";	.scl	2;	.type	32;	.endef
	.def	"fclose";	.scl	2;	.type	32;	.endef
	.def	"free";	.scl	2;	.type	32;	.endef
