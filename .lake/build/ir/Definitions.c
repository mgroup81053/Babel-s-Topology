// Lean compiler output
// Module: Definitions
// Imports: public import Init public import Mathlib.Topology.Separation.Regular public import Mathlib.Topology.UnitInterval public import Mathlib.Topology.Separation.CompletelyRegular public import Mathlib.Topology.Separation.GDelta
#include <lean/lean.h>
#if defined(__clang__)
#pragma clang diagnostic ignored "-Wunused-parameter"
#pragma clang diagnostic ignored "-Wunused-label"
#elif defined(__GNUC__) && !defined(__CLANG__)
#pragma GCC diagnostic ignored "-Wunused-parameter"
#pragma GCC diagnostic ignored "-Wunused-label"
#pragma GCC diagnostic ignored "-Wunused-but-set-variable"
#endif
#ifdef __cplusplus
extern "C" {
#endif
lean_object* initialize_Init(uint8_t builtin);
lean_object* initialize_mathlib_Mathlib_Topology_Separation_Regular(uint8_t builtin);
lean_object* initialize_mathlib_Mathlib_Topology_UnitInterval(uint8_t builtin);
lean_object* initialize_mathlib_Mathlib_Topology_Separation_CompletelyRegular(uint8_t builtin);
lean_object* initialize_mathlib_Mathlib_Topology_Separation_GDelta(uint8_t builtin);
static bool _G_initialized = false;
LEAN_EXPORT lean_object* initialize_babels__topology_Definitions(uint8_t builtin) {
lean_object * res;
if (_G_initialized) return lean_io_result_mk_ok(lean_box(0));
_G_initialized = true;
res = initialize_Init(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_mathlib_Mathlib_Topology_Separation_Regular(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_mathlib_Mathlib_Topology_UnitInterval(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_mathlib_Mathlib_Topology_Separation_CompletelyRegular(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_mathlib_Mathlib_Topology_Separation_GDelta(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
return lean_io_result_mk_ok(lean_box(0));
}
#ifdef __cplusplus
}
#endif
