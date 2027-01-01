import Mathlib

/-!
# Primitive source identity and source record
AnTT port: UGS-Rattle/antt/src/Source.antt
Mathematical authority: UGS-I §§2.1; UGS-II §§2.1–2.4 and A0–A1;
D37 primary §2 in the 088-branch Books corpus.

The payload encodings remain abstract, exactly as in the source module.
-/

namespace UGSLean.Source

universe uI uC uP uV

/-- Immutable identity of one primitive UGS source. -/
structure SourceIdentity (PrimitiveSourceToken : Type uI) where
  token : PrimitiveSourceToken

/-- Source context is kept distinct from identity and parameters. -/
structure SourceContextRecord (ContextPayload : Type uC) where
  payload : ContextPayload

/-- Source parameters are a separately typed source component. -/
structure SourceParametersRecord (ParameterPayload : Type uP) where
  payload : ParameterPayload

/-- Provenance is retained as its own typed component. -/
structure SourceProvenanceRecord (ProvenancePayload : Type uV) where
  payload : ProvenancePayload

/-- The primitive source record keeps identity, context, parameters,
and provenance as four distinct fields. -/
structure PrimitiveSourceRecord
    (PrimitiveSourceToken : Type uI)
    (ContextPayload : Type uC)
    (ParameterPayload : Type uP)
    (ProvenancePayload : Type uV) where
  identity : SourceIdentity PrimitiveSourceToken
  context : SourceContextRecord ContextPayload
  parameters : SourceParametersRecord ParameterPayload
  provenance : SourceProvenanceRecord ProvenancePayload

end UGSLean.Source
