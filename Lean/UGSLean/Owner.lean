import UGSLean.Source

/-!
# Source-indexed owner and occurrence registry
AnTT port: UGS-Rattle/antt/src/Owner.antt
Mathematical authority: D37 primary §2; UGS-I §§2–4 and Proof Crosswalk;
UGS-II A3 / SW2.

Dependent indices keep every occurrence, first insertion, alias and
incidence attached to an owner in this same source registry.
-/

namespace UGSLean.Owner

open UGSLean.Source

universe uO uE uS uG uOV uEV uT uIV uOI uEI uAI uII

structure OwnerId (OwnerToken : Type uO) where
  token : OwnerToken

structure OccurrenceId (OccurrenceToken : Type uE) where
  token : OccurrenceToken

inductive TPAliasKind
  | TAlias
  | PAlias
  deriving DecidableEq, Repr

structure OwnerRecord
    (OwnerToken : Type uO) (SourceToken : Type uS)
    (GenealogyPayload : Type uG) (OwnerProvenance : Type uOV) where
  id : OwnerId OwnerToken
  source : SourceIdentity SourceToken
  genealogy : GenealogyPayload
  provenance : OwnerProvenance

structure OccurrenceRecord
    {OwnerToken : Type uO} (owner : OwnerId OwnerToken)
    (OccurrenceToken : Type uE) (OccurrencePayload : Type uEV) where
  id : OccurrenceId OccurrenceToken
  payload : OccurrencePayload

structure FirstInsertion
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    (owner : OwnerId OwnerToken) (occurrence : OccurrenceId OccurrenceToken)
    (ChronologyPayload : Type uT) (InsertionProvenance : Type uIV) where
  chronology : ChronologyPayload
  provenance : InsertionProvenance

structure TPAliasView
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    (owner : OwnerId OwnerToken) (occurrence : OccurrenceId OccurrenceToken)
    (AliasPayload : Type uIV) where
  kind : TPAliasKind
  payload : AliasPayload

structure OwnerOccurrenceIncidence
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    (owner : OwnerId OwnerToken) (occurrence : OccurrenceId OccurrenceToken)
    (IncidencePayload : Type uIV) where
  payload : IncidencePayload

/-- Canonical registry. Each dependent object is indexed by the owner and
occurrence selected from this same registry value. -/
structure OwnerRegistryRecord
    (OwnerToken : Type uO) (OccurrenceToken : Type uE)
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (GenealogyPayload : Type uG)
    (OwnerProvenance : Type uOV) (OccurrencePayload : Type uEV)
    (ChronologyPayload : Type uT) (InsertionProvenance : Type uIV)
    (AliasPayload : Type uIV) (IncidencePayload : Type uIV)
    (OwnerIndex : Type uOI) (OccurrenceIndex : Type uEI)
    (AliasIndex : Type uAI) (IncidenceIndex : Type uII) where
  owners : OwnerIndex → OwnerRecord OwnerToken SourceToken GenealogyPayload OwnerProvenance
  owner_source_matches : ∀ i, (owners i).source = source
  occurrence_owner : OccurrenceIndex → OwnerIndex
  occurrences : ∀ i, OccurrenceRecord (owners (occurrence_owner i)).id
    OccurrenceToken OccurrencePayload
  first_occurrence : OwnerIndex → OccurrenceIndex
  first_occurrence_belongs_to_owner : ∀ i, occurrence_owner (first_occurrence i) = i
  first_insertions : ∀ i, FirstInsertion (owners i).id
    (occurrences (first_occurrence i)).id ChronologyPayload InsertionProvenance
  alias_owner : AliasIndex → OwnerIndex
  alias_occurrence : AliasIndex → OccurrenceIndex
  alias_owner_agrees : ∀ i, alias_owner i = occurrence_owner (alias_occurrence i)
  aliases : ∀ i, TPAliasView (owners (alias_owner i)).id
    (occurrences (alias_occurrence i)).id AliasPayload
  incidence_owner : IncidenceIndex → OwnerIndex
  incidence_occurrence : IncidenceIndex → OccurrenceIndex
  incidence_owner_agrees : ∀ i,
    incidence_owner i = occurrence_owner (incidence_occurrence i)
  incidence : ∀ i, OwnerOccurrenceIncidence (owners (incidence_owner i)).id
    (occurrences (incidence_occurrence i)).id IncidencePayload

end UGSLean.Owner
