# This file allows users to call find_package(Clang) and pick up our targets.

# Compute the installation prefix from this LLVMConfig.cmake file location.
get_filename_component(CLANG_INSTALL_PREFIX "${CMAKE_CURRENT_LIST_FILE}" REALPATH)
get_filename_component(CLANG_INSTALL_PREFIX "${CLANG_INSTALL_PREFIX}" PATH)
get_filename_component(CLANG_INSTALL_PREFIX "${CLANG_INSTALL_PREFIX}" PATH)
get_filename_component(CLANG_INSTALL_PREFIX "${CLANG_INSTALL_PREFIX}" PATH)
get_filename_component(CLANG_INSTALL_PREFIX "${CLANG_INSTALL_PREFIX}" PATH)

set(LLVM_VERSION 24.0.1)
find_package(LLVM ${LLVM_VERSION} EXACT REQUIRED CONFIG
             HINTS "${CLANG_INSTALL_PREFIX}/lib/cmake/llvm")

set(CLANG_EXPORTED_TARGETS "clang-tblgen;clang-resource-headers;clangBasic;clangAPINotes;clangLex;clangParse;clangAST;clangDynamicASTMatchers;clangASTMatchers;clangCrossTU;clangSema;clangCodeGenUtils;clangCodeGen;clangAnalysis;clangAnalysisFlowSensitive;clangAnalysisFlowSensitiveModels;clangAnalysisLifetimeSafety;clangEdit;clangExtractAPI;clangRewrite;clangDriver;clangOptions;clangSerialization;clangRewriteFrontend;clangFrontend;clangFrontendTool;clangToolingCore;clangToolingInclusions;clangToolingInclusionsStdlib;clangToolingRefactoring;clangToolingASTDiff;clangToolingSyntax;clangTransformer;clangTooling;clangDependencyScanning;clangDirectoryWatcher;clangIndex;clangIndexSerialization;clangInstallAPI;clangScalableStaticAnalysisAnalyses;clangScalableStaticAnalysisCore;clangScalableStaticAnalysisFrontend;clangScalableStaticAnalysisSourceTransformation;clangScalableStaticAnalysisTool;clangStaticAnalyzerCore;clangStaticAnalyzerCheckers;clangStaticAnalyzerFrontend;clangFormat;clangInterpreter;clangSupport;clangUnifiedSymbolResolution;diagtool;clang;clang-format;clangHandleCXX;clangHandleLLVM;clang-linker-wrapper;clang-nvlink-wrapper;clang-offload-bundler;clang-scan-deps;clang-ssaf-analyzer;clang-ssaf-format;clang-ssaf-linker;clang-ssaf-src-edit-merge;clang-sycl-linker;clang-installapi;clang-refactor;clang-cpp;clang-check;clang-extdef-mapping;clangApplyReplacements;clang-apply-replacements;clangReorderFields;clang-reorder-fields;modularize;clangTidy;clangTidyAndroidModule;clangTidyAbseilModule;clangTidyAlteraModule;clangTidyBoostModule;clangTidyBugproneModule;clangTidyCERTModule;clangTidyConcurrencyModule;clangTidyCppCoreGuidelinesModule;clangTidyCustomModule;clangTidyDarwinModule;clangTidyFuchsiaModule;clangTidyGoogleModule;clangTidyLinuxKernelModule;clangTidyLLVMModule;clangTidyLLVMLibcModule;clangTidyMiscModule;clangTidyModernizeModule;clangTidyMPIModule;clangTidyObjCModule;clangTidyOpenMPModule;clangTidyPerformanceModule;clangTidyPortabilityModule;clangTidyReadabilityModule;clangTidyPlugin;clangTidyMain;clang-tidy;clangTidyUtils;clangChangeNamespace;clang-change-namespace;clangDocSupport;clangDoc;clang-doc;clangIncludeFixer;clangIncludeFixerPlugin;clang-include-fixer;findAllSymbols;find-all-symbols;clangMove;clang-move;clangQuery;clang-query;clangIncludeCleaner;clang-include-cleaner;pp-trace;clangdSupport;clangDaemon;clangDaemonTweaks;clangdMain;clangd;clangdRemoteIndex;libclang;offload-arch")
set(CLANG_CMAKE_DIR "${CLANG_INSTALL_PREFIX}/lib/cmake/clang")
set(CLANG_INCLUDE_DIRS "${CLANG_INSTALL_PREFIX}/include")
set(CLANG_LINK_CLANG_DYLIB "OFF")
set(CLANG_DEFAULT_LINKER "lld")
set(CLANG_DEFAULT_UNWINDLIB "")

# Provide all our library targets to users. Skip when
# LLVM_OMIT_EXPORTS_FROM_CONFIG flag is set.
if(NOT LLVM_OMIT_EXPORTS_FROM_CONFIG)
  # When ClangIR is enabled and MLIR was built as a project in its own right,
  # Clang's exported targets reference MLIR targets that are owned by the MLIR
  # package rather than re-exported here. Load that package first so the
  # references in ClangTargets.cmake resolve. This stays inside the
  # LLVM_OMIT_EXPORTS_FROM_CONFIG guard because MLIRTargets.cmake in turn
  # references LLVM targets, which are not imported in that mode.
  #
  # When MLIR is only an implicit dependency of ClangIR, no MLIR package is
  # installed; the reachable MLIR targets are then part of ClangTargets.cmake
  # itself and this block is skipped.
  #
  # The lookup is deliberately optional and quiet. Whether MLIR is actually
  # needed depends on which export sets were installed: a distribution
  # (LLVM_DISTRIBUTION_COMPONENTS / LLVM_DISTRIBUTIONS) may ship only targets
  # that do not link MLIR, in which case no MLIR package exists and none is
  # required. The targets file below is the source of truth: it verifies
  # that every target it references is defined and otherwise marks Clang as
  # not found, honoring the consumer's REQUIRED/QUIET. We only add a hint
  # about MLIR to that message.
  #
  # The numeric version components are used because find_package(LLVM)
  # above overwrites LLVM_VERSION with the package version string
  # (e.g. "24.0.0git"), which find_package rejects as a version argument.
  if(OFF)
    # CMake >= 4.1 lets a consumer set CMAKE_FIND_REQUIRED to make every
    # find_package() REQUIRED. find_package(Clang) unsets it while loading
    # this file, but include(ClangConfig) does not, so clear and restore it
    # around the lookup to keep MLIR optional in that case too.
    if(DEFINED CMAKE_FIND_REQUIRED)
      set(_clang_saved_find_required "${CMAKE_FIND_REQUIRED}")
    endif()
    set(CMAKE_FIND_REQUIRED OFF)
    find_package(MLIR
      ${LLVM_VERSION_MAJOR}.${LLVM_VERSION_MINOR}.${LLVM_VERSION_PATCH}
      EXACT CONFIG QUIET HINTS "")
    if(DEFINED _clang_saved_find_required)
      set(CMAKE_FIND_REQUIRED "${_clang_saved_find_required}")
      unset(_clang_saved_find_required)
    else()
      unset(CMAKE_FIND_REQUIRED)
    endif()
  endif()
  include("${CLANG_CMAKE_DIR}/ClangTargets.cmake")
  if(OFF AND NOT MLIR_FOUND AND CMAKE_FIND_PACKAGE_NAME
     AND DEFINED ${CMAKE_FIND_PACKAGE_NAME}_FOUND
     AND NOT ${CMAKE_FIND_PACKAGE_NAME}_FOUND)
    string(APPEND ${CMAKE_FIND_PACKAGE_NAME}_NOT_FOUND_MESSAGE
      "\nThis Clang was built with ClangIR, whose libraries depend on MLIR, "
      "but no MLIR "
      "${LLVM_VERSION_MAJOR}.${LLVM_VERSION_MINOR}.${LLVM_VERSION_PATCH} "
      "package was found (searched \"\" and the "
      "usual find_package locations). Install the MLIR CMake package from the "
      "same build or point MLIR_DIR at it.")
  endif()
endif()

# By creating clang-tablegen-targets here, subprojects that depend on Clang's
# tablegen-generated headers can always depend on this target whether building
# in-tree with Clang or not.
if(NOT TARGET clang-tablegen-targets)
  add_custom_target(clang-tablegen-targets)
endif()
