#ifdef CODEGENSTART
__CODEGENSTART = DIAG_START_CODEGEN,
#undef CODEGENSTART
#endif

DIAG(err_cir_bc_write_failed, CLASS_ERROR, (unsigned)diag::Severity::Fatal, "could not write ClangIR bytecode to output stream", 0, SFINAE_SubstitutionFailure, false, true, true, false, 0, 31157, 0)
DIAG(err_cir_mlir_diagnostic, CLASS_ERROR, (unsigned)diag::Severity::Error, "%0", 0, SFINAE_SubstitutionFailure, false, true, true, false, 0, 31240, 0)
DIAG(err_cir_to_cir_transform_failed, CLASS_ERROR, (unsigned)diag::Severity::Fatal, "CIR-to-CIR transformation failed", 0, SFINAE_SubstitutionFailure, false, true, true, false, 0, 31264, 0)
DIAG(err_cir_verification_failed_pre_passes, CLASS_ERROR, (unsigned)diag::Severity::Fatal, "CIR module verification error before running CIR-to-CIR passes", 0, SFINAE_SubstitutionFailure, false, true, true, false, 0, 31296, 0)
DIAG(note_cir_mlir_diagnostic, CLASS_NOTE, (unsigned)diag::Severity::Fatal, "%0", 0, SFINAE_Suppress, false, false, true, false, 0, 154681, 0)
DIAG(remark_cir_mlir_diagnostic, CLASS_REMARK, (unsigned)diag::Severity::Ignored, "%0", 933, SFINAE_Suppress, false, false, true, false, 0, 188700, 0)
DIAG(warn_cir_mlir_diagnostic, CLASS_WARNING, (unsigned)diag::Severity::Warning, "%0", 192, SFINAE_Suppress, false, false, true, false, 0, 197818, 0)
