.section ".debug_abbrev"
.subsection 0
.Ldebug_abbrev_start:

	.byte 1,17,1,37,8,3,8,27,8,19,11,17,1,18,1,16,6,0,0,2,46,1,3,8,135,64,8,58,15,59,15,90
	.byte 8,17,1,18,1,64,10,0,0,3,5,0,3,8,73,19,2,10,0,0,15,5,0,3,8,73,19,2,6,0,0,4
	.byte 36,0,11,11,62,11,3,8,0,0,5,2,1,3,8,11,15,0,0,17,2,0,3,8,11,15,0,0,6,13,0,3
	.byte 8,73,19,56,10,0,0,7,22,0,3,8,73,19,0,0,8,4,1,3,8,11,15,73,19,0,0,9,40,0,3,8
	.byte 28,13,0,0,10,57,1,3,8,0,0,11,52,0,3,8,73,19,2,10,0,0,12,52,0,3,8,73,19,2,6,0
	.byte 0,13,15,0,73,19,0,0,14,16,0,73,19,0,0,16,28,0,73,19,56,10,0,0,18,46,0,3,8,17,1,18
	.byte 1,0,0,0
.section ".debug_info"
.subsection 0
.Ldebug_info_start:

.LDIFF_SYM0=.Ldebug_info_end - .Ldebug_info_begin
	.long .LDIFF_SYM0
.Ldebug_info_begin:

	.short 2
	.long .Ldebug_abbrev_start
	.byte 4,1
	.string "Mono AOT Compiler 10.0.15.0 (10.0.1526.53008 @Commit: 8e0f8ed2312954727f8919d7d1c2f78b483b4ee7)"
	.string "System.Diagnostics.FileVersionInfo.dll"
	.string ""

	.byte 2,0,0,0,0,0,0,0,0
.LDIFF_SYM1=.Ldebug_line_start - .Ldebug_line_section_start
	.long .LDIFF_SYM1
.LDIE_I1:

	.byte 4,1,5
	.string "sbyte"
.LDIE_U1:

	.byte 4,1,7
	.string "byte"
.LDIE_I2:

	.byte 4,2,5
	.string "short"
.LDIE_U2:

	.byte 4,2,7
	.string "ushort"
.LDIE_I4:

	.byte 4,4,5
	.string "int"
.LDIE_U4:

	.byte 4,4,7
	.string "uint"
.LDIE_I8:

	.byte 4,8,5
	.string "long"
.LDIE_U8:

	.byte 4,8,7
	.string "ulong"
.LDIE_I:

	.byte 4,4,5
	.string "intptr"
.LDIE_U:

	.byte 4,4,7
	.string "uintptr"
.LDIE_R4:

	.byte 4,4,4
	.string "float"
.LDIE_R8:

	.byte 4,8,4
	.string "double"
.LDIE_BOOLEAN:

	.byte 4,1,2
	.string "boolean"
.LDIE_CHAR:

	.byte 4,2,8
	.string "char"
.LDIE_STRING:

	.byte 4,4,1
	.string "string"
.LDIE_OBJECT:

	.byte 4,4,1
	.string "object"
.LDIE_SZARRAY:

	.byte 4,4,1
	.string "object"
.section ".debug_loc"
.subsection 0
.Ldebug_loc_start:
.section ".debug_frame"
.subsection 0
	.align 3

.LDIFF_SYM2=.Lcie0_end - .Lcie0_start
	.long .LDIFF_SYM2
.Lcie0_start:

	.long -1
	.byte 3
	.string ""

	.byte 1,124,14,12,13,0
	.align 2
.Lcie0_end:
.text 0
	.align 3
jit_code_start:

	.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
.text 0
	.align 2
.Lm_19:
	.local _PrivateImplementationDetails_InlineArrayAsReadOnlySpan_TBuffer_REF_TElement_REF_TBuffer_REF__int
	.type _PrivateImplementationDetails_InlineArrayAsReadOnlySpan_TBuffer_REF_TElement_REF_TBuffer_REF__int,#function
_PrivateImplementationDetails_InlineArrayAsReadOnlySpan_TBuffer_REF_TElement_REF_TBuffer_REF__int:

	.byte 0,65,45,233,32,208,77,226,4,128,141,229,0,0,141,229,24,16,141,229,28,32,141,229,0,0,159,229,0,0,0,234
	.long mono_aot_System_Diagnostics_FileVersionInfo_got - . + 16
	.byte 0,0,159,231,0,192,144,229,0,0,92,227,0,0,0,10
bl .Lp_1

	.byte 1,0,160,227,0,0,80,227,18,0,0,10,0,0,160,227,8,0,141,229,0,0,160,227,12,0,141,229,24,0,157,229
	.byte 8,0,141,229,28,0,157,229,12,0,141,229,8,0,157,229,16,0,141,229,12,0,157,229,20,0,141,229,0,0,157,229
	.byte 16,16,157,229,0,16,128,229,20,16,157,229,4,16,128,229,32,208,141,226,0,129,189,232,4,0,157,229,234,255,255,234

	.size _PrivateImplementationDetails_InlineArrayAsReadOnlySpan_TBuffer_REF_TElement_REF_TBuffer_REF__int,.-_PrivateImplementationDetails_InlineArrayAsReadOnlySpan_TBuffer_REF_TElement_REF_TBuffer_REF__int
.Lme_19:
.text 0
	.align 2
.Lm_1a:
	.local _PrivateImplementationDetails_InlineArrayElementRef_TBuffer_REF_TElement_REF_TBuffer_REF__int
	.type _PrivateImplementationDetails_InlineArrayElementRef_TBuffer_REF_TElement_REF_TBuffer_REF__int,#function
_PrivateImplementationDetails_InlineArrayElementRef_TBuffer_REF_TElement_REF_TBuffer_REF__int:

	.byte 0,65,45,233,16,208,77,226,0,128,141,229,4,0,141,229,8,16,141,229,0,0,159,229,0,0,0,234
	.long mono_aot_System_Diagnostics_FileVersionInfo_got - . + 16
	.byte 0,0,159,231,0,192,144,229,0,0,92,227,0,0,0,10
bl .Lp_1

	.byte 1,0,160,227,0,0,80,227,5,0,0,10,8,0,157,229,0,17,160,225,4,0,157,229,1,0,128,224,16,208,141,226
	.byte 0,129,189,232,0,0,157,229,247,255,255,234

	.size _PrivateImplementationDetails_InlineArrayElementRef_TBuffer_REF_TElement_REF_TBuffer_REF__int,.-_PrivateImplementationDetails_InlineArrayElementRef_TBuffer_REF_TElement_REF_TBuffer_REF__int
.Lme_1a:
.text 0
	.align 3
jit_code_end:

	.byte 0,0,0,0
.section ".data.rel.ro"
.subsection 0
	.align 3
method_addresses:
	.local method_addresses
	.type method_addresses,#object
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=method_addresses
.ltorg
ldr pc,=.Lm_19
.ltorg
ldr pc,=.Lm_1a
.ltorg
ldr pc,=method_addresses
.ltorg
method_addresses_end:

.section ".rodata"
.subsection 0
	.align 3
unbox_trampolines:
unbox_trampolines_end:

	.long 0
.text 0
	.align 3
unbox_trampoline_addresses:

	.long 0
.section ".rodata"
.subsection 0
	.align 3
method_info_offsets:

	.byte 28,0,0,0,10,0,0,0,3,0,0,0,2,0,0,0,0,0,10,0,20,0,0,0,0,0,0,0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,4,255,255,255,255,251
.section ".rodata"
.subsection 0
	.align 3
method_flags_table:

	.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
.section ".rodata"
.subsection 0
	.align 3
extra_method_table:

	.byte 11,0,0,0,11,0,0,0,4,0,0,0,2,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0,0,0,0
.section ".rodata"
.subsection 0
	.align 3
extra_method_info_offsets:

	.byte 0,0,0,0
.section ".rodata"
.subsection 0
	.align 3
class_name_table:

	.byte 19,0,0,0,0,0,6,0,19,0,0,0,0,0,0,0,0,0,0,0,0,0,4,0,0,0,1,0,0,0,5,0
	.byte 0,0,9,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 0,0,2,0,0,0,0,0,0,0,8,0,0,0,7,0,0,0
.section ".rodata"
.subsection 0
	.align 3
got_info_offsets:

	.byte 25,0,0,0,10,0,0,0,3,0,0,0,2,0,0,0,0,0,10,0,20,0,9,2,1,1,1,1,1,1,1,1
	.byte 21,2,2,2,2,3,2,2,2,2,42,3,2,3,3
.section ".rodata"
.subsection 0
	.align 3
ex_info_offsets:

	.byte 28,0,0,0,10,0,0,0,3,0,0,0,2,0,0,0,0,0,10,0,20,0,0,0,0,0,0,0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,88,78,255,255,255,255,90
.section ".rodata"
.subsection 1
	.align 3
unwind_info:

	.byte 21,12,13,0,68,14,8,136,2,142,1,68,14,40,2,128,10,68,14,8,68,11,21,12,13,0,68,14,8,136,2,142
	.byte 1,68,14,24,2,72,10,68,14,8,68,11
.section ".rodata"
.subsection 0
	.align 3
class_info_offsets:

	.byte 9,0,0,0,10,0,0,0,1,0,0,0,2,0,0,0,0,0,128,214,7,23,23,24,103,23,20,23

.text 0
	.align 4
plt:
mono_aot_System_Diagnostics_FileVersionInfo_plt:
	.local plt__jit_icall_mono_threads_state_poll
	.type plt__jit_icall_mono_threads_state_poll,#function
plt__jit_icall_mono_threads_state_poll:
.Lp_1:

	.byte 0,192,159,229,12,240,159,231
	.long mono_aot_System_Diagnostics_FileVersionInfo_got - . + 100,56
	.size plt__jit_icall_mono_threads_state_poll,.-plt__jit_icall_mono_threads_state_poll
	.size mono_aot_System_Diagnostics_FileVersionInfo_plt,.-mono_aot_System_Diagnostics_FileVersionInfo_plt
plt_end:
.section ".rodata"
.subsection 0
	.align 3
image_table:

	.byte 2,0,0,0,83,121,115,116,101,109,46,68,105,97,103,110,111,115,116,105,99,115,46,70,105,108,101,86,101,114,115,105
	.byte 111,110,73,110,102,111,0,50,49,66,68,67,52,54,51,45,70,70,65,66,45,52,66,65,70,45,66,67,70,51,45,53
	.byte 48,56,53,69,66,70,69,70,67,57,57,0,0,98,48,51,102,53,102,55,102,49,49,100,53,48,97,51,97,0,0,0
	.byte 1,0,0,0,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,83,121,115,116,101,109,46,80,114,105,118,97
	.byte 116,101,46,67,111,114,101,76,105,98,0,55,57,57,66,57,69,67,52,45,54,54,51,56,45,52,50,70,66,45,65,70
	.byte 53,55,45,50,54,67,67,66,50,51,66,48,68,68,49,0,0,55,99,101,99,56,53,100,55,98,101,97,55,55,57,56
	.byte 101,0,0,0,0,0,0,0,1,0,0,0,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
.section ".rodata"
.subsection 0
	.align 3
weak_field_indexes:

	.byte 0,0,0,0
.section ".bss"
.subsection 0
	.align 3
	.local mono_aot_System_Diagnostics_FileVersionInfo_got
	.type mono_aot_System_Diagnostics_FileVersionInfo_got,#object
mono_aot_System_Diagnostics_FileVersionInfo_got:
	.skip 108
got_end:
.section ".rodata"
.subsection 0
	.align 3
blob:

	.byte 0,25,0,0,0,26,0,0,0,11,0,36,38,45,50,52,32,47,48,55,8,55,9,55,10,55,11,55,12,55,128,243
	.byte 6,80,6,89,6,91,6,92,6,96,6,128,249,6,83,6,128,165,6,128,142,6,128,141,6,128,249,5,0,30,0,1
	.byte 1,26,5,1,28,7,59,5,0,30,1,1,1,26,5,1,28,7,71,2,7,66,7,78,11,0,2,1,8,12,0,13
	.byte 4,12,0,11,255,253,0,0,0,1,8,0,26,2,83,0,0,5,22,136,1,12,96,13,128,136,68,128,152,0,3,6
	.byte 68,11,48,1,20,5,0,30,0,1,1,27,5,1,28,7,128,133,5,0,30,1,1,1,27,5,1,28,7,128,146,2
	.byte 7,128,140,7,128,153,11,22,2,1,8,12,0,13,0,12,0,12,255,253,0,0,0,1,8,0,27,2,128,159,0,0
	.byte 5,12,128,1,12,32,15,80,64,96,0,5,1,64,6,4,0,8,5,4,1,0,0,128,144,8,0,0,1,4,128,152
	.byte 8,0,0,1,193,0,2,160,193,0,2,157,193,0,2,156,193,0,2,155,4,128,152,8,0,0,1,193,0,2,160,193
	.byte 0,2,157,193,0,2,156,193,0,2,155,4,128,144,128,128,0,0,8,193,0,6,42,193,0,6,41,193,0,6,43,193
	.byte 0,2,155,24,128,144,12,0,0,4,193,0,1,249,193,0,1,248,193,0,1,251,193,0,2,155,193,0,1,250,193,0
	.byte 2,6,193,0,1,254,193,0,2,22,193,0,2,23,193,0,2,24,193,0,2,25,193,0,2,26,193,0,2,27,193,0
	.byte 2,28,193,0,2,29,193,0,2,30,193,0,2,31,193,0,2,32,193,0,2,33,193,0,2,34,193,0,2,35,193,0
	.byte 2,36,193,0,1,253,193,0,2,37,4,128,144,8,0,0,1,193,0,2,160,193,0,2,157,193,0,2,156,193,0,2
	.byte 155,4,128,160,104,0,0,4,193,0,2,160,193,0,2,157,18,193,0,2,155,4,128,144,8,0,0,1,193,0,2,160
	.byte 193,0,2,157,193,0,2,156,193,0,2,155,255,255,255,255,255,115,103,101,110,0
.section ".rodata"
.subsection 1
runtime_version:
	.string ""
.section ".rodata"
.subsection 1
assembly_guid:
	.string "21BDC463-FFAB-4BAF-BCF3-5085EBFEFC99"
.section ".rodata"
.subsection 1
assembly_name:
	.string "System.Diagnostics.FileVersionInfo"
.data 0
	.align 3
mono_aot_file_info:
	.globl mono_aot_file_info
	.type mono_aot_file_info,#object

	.long 187,0
	.align 2
	.long mono_aot_System_Diagnostics_FileVersionInfo_got
	.align 2
	.long 0
	.align 2
	.long 0
	.align 2
	.long 0
	.align 2
	.long 0
	.align 2
	.long jit_code_start
	.align 2
	.long jit_code_end
	.align 2
	.long method_addresses
	.align 2
	.long 0
	.align 2
	.long 0
	.align 2
	.long blob
	.align 2
	.long class_name_table
	.align 2
	.long class_info_offsets
	.align 2
	.long method_info_offsets
	.align 2
	.long ex_info_offsets
	.align 2
	.long extra_method_info_offsets
	.align 2
	.long extra_method_table
	.align 2
	.long got_info_offsets
	.align 2
	.long 0
	.align 2
	.long image_table
	.align 2
	.long weak_field_indexes
	.align 2
	.long method_flags_table
	.align 2
	.long mem_end
	.align 2
	.long assembly_guid
	.align 2
	.long runtime_version
	.align 2
	.long 0
	.align 2
	.long 0
	.align 2
	.long 0
	.align 2
	.long 0
	.align 2
	.long 0
	.align 2
	.long 0
	.align 2
	.long 0
	.align 2
	.long assembly_name
	.align 2
	.long plt
	.align 2
	.long plt_end
	.align 2
	.long unwind_info
	.align 2
	.long unbox_trampolines
	.align 2
	.long unbox_trampolines_end
	.align 2
	.long unbox_trampoline_addresses

	.long 25,25,108,100,2,28,0,32
	.long 374417919,0,465,128,8,8,7,9
	.long 0,0,8,25,0,0,0,0
	.long 0,0,0,0,0,0,0,0
	.long 0,0,0,0,0,0,0,0
	.long 0,0,0,0,0,0,0,0
	.long 0,0,0,0,0,0,0,0
	.long 0,0,0,0,0
	.byte 249,190,76,181,172,16,37,102,117,251,151,123,116,151,174,203
.section ".debug_info"
.subsection 0
.LTDIE_2:

	.byte 17
	.string "System_Object"

	.byte 8,7
	.string "System_Object"

.LDIFF_SYM3=.LTDIE_2 - .Ldebug_info_start
	.long .LDIFF_SYM3
.LTDIE_2_POINTER:

	.byte 13
.LDIFF_SYM4=.LTDIE_2 - .Ldebug_info_start
	.long .LDIFF_SYM4
.LTDIE_2_REFERENCE:

	.byte 14
.LDIFF_SYM5=.LTDIE_2 - .Ldebug_info_start
	.long .LDIFF_SYM5
.LTDIE_1:

	.byte 5
	.string "System_ValueType"

	.byte 8,16
.LDIFF_SYM6=.LTDIE_2 - .Ldebug_info_start
	.long .LDIFF_SYM6
	.byte 2,35,0,0,7
	.string "System_ValueType"

.LDIFF_SYM7=.LTDIE_1 - .Ldebug_info_start
	.long .LDIFF_SYM7
.LTDIE_1_POINTER:

	.byte 13
.LDIFF_SYM8=.LTDIE_1 - .Ldebug_info_start
	.long .LDIFF_SYM8
.LTDIE_1_REFERENCE:

	.byte 14
.LDIFF_SYM9=.LTDIE_1 - .Ldebug_info_start
	.long .LDIFF_SYM9
.LTDIE_0:

	.byte 5
	.string "System_Int32"

	.byte 12,16
.LDIFF_SYM10=.LTDIE_1 - .Ldebug_info_start
	.long .LDIFF_SYM10
	.byte 2,35,0,6
	.string "m_value"

.LDIFF_SYM11=.LDIE_I4 - .Ldebug_info_start
	.long .LDIFF_SYM11
	.byte 2,35,8,0,7
	.string "System_Int32"

.LDIFF_SYM12=.LTDIE_0 - .Ldebug_info_start
	.long .LDIFF_SYM12
.LTDIE_0_POINTER:

	.byte 13
.LDIFF_SYM13=.LTDIE_0 - .Ldebug_info_start
	.long .LDIFF_SYM13
.LTDIE_0_REFERENCE:

	.byte 14
.LDIFF_SYM14=.LTDIE_0 - .Ldebug_info_start
	.long .LDIFF_SYM14
	.byte 2
	.string "<PrivateImplementationDetails>:InlineArrayAsReadOnlySpan<TBuffer_REF,_TElement_REF>"
	.string "_PrivateImplementationDetails_InlineArrayAsReadOnlySpan_TBuffer_REF_TElement_REF_TBuffer_REF__int"

	.byte 0,0
	.string "<PrivateImplementationDetails>:InlineArrayAsReadOnlySpan<TBuffer_REF,_TElement_REF>"
	.long .Lm_19
	.long .Lme_19

	.byte 2,118,16,3
	.string "param0"

.LDIFF_SYM15=.LDIE_I - .Ldebug_info_start
	.long .LDIFF_SYM15
	.byte 2,125,24,3
	.string "param1"

.LDIFF_SYM16=.LDIE_I4 - .Ldebug_info_start
	.long .LDIFF_SYM16
	.byte 2,125,28,0

.section ".debug_frame"
.subsection 0

.LDIFF_SYM17=.Lfde0_end - .Lfde0_start
	.long .LDIFF_SYM17
.Lfde0_start:

	.long 0
	.align 2
	.long .Lm_19

.LDIFF_SYM18=.Lme_19 - .Lm_19
	.long .LDIFF_SYM18
	.byte 68,14,8,136,2,142,1,68,14,40,2,128,10,68,14,8,68,11
	.align 2
.Lfde0_end:

.section ".debug_info"
.subsection 0

	.byte 2
	.string "<PrivateImplementationDetails>:InlineArrayElementRef<TBuffer_REF,_TElement_REF>"
	.string "_PrivateImplementationDetails_InlineArrayElementRef_TBuffer_REF_TElement_REF_TBuffer_REF__int"

	.byte 0,0
	.string "<PrivateImplementationDetails>:InlineArrayElementRef<TBuffer_REF,_TElement_REF>"
	.long .Lm_1a
	.long .Lme_1a

	.byte 2,118,16,3
	.string "param0"

.LDIFF_SYM19=.LDIE_I - .Ldebug_info_start
	.long .LDIFF_SYM19
	.byte 2,125,4,3
	.string "param1"

.LDIFF_SYM20=.LDIE_I4 - .Ldebug_info_start
	.long .LDIFF_SYM20
	.byte 2,125,8,0

.section ".debug_frame"
.subsection 0

.LDIFF_SYM21=.Lfde1_end - .Lfde1_start
	.long .LDIFF_SYM21
.Lfde1_start:

	.long 0
	.align 2
	.long .Lm_1a

.LDIFF_SYM22=.Lme_1a - .Lm_1a
	.long .LDIFF_SYM22
	.byte 68,14,8,136,2,142,1,68,14,24,2,72,10,68,14,8,68,11
	.align 2
.Lfde1_end:

.section ".debug_info"
.subsection 0

	.byte 0
.Ldebug_info_end:
.section ".debug_line"
.subsection 0
.Ldebug_line_section_start:
.Ldebug_line_start:

	.long .Ldebug_line_end - . -4
	.short 2
	.long .Ldebug_line_header_end - . -4
	.byte 1,1,251,14,13,0,1,1,1,1,0,0,0,1,0,0,1
.section ".debug_line"
.subsection 0

	.byte 0
	.string "<unknown>"

	.byte 0,0,0,0
.Ldebug_line_header_end:

	.byte 0,1,1
.Ldebug_line_end:
.text 1
	.align 3
mem_end:
