import Mathlib

open scoped BigOperators

/-- Tree subgraphs of order `k`, with both vertices and edges retained. -/
abbrev CambieJookenWagnerQ19.SubtreesOfOrder {V : Type} (G : SimpleGraph V) (k : ℕ) :=
  {H : G.Subgraph // H.coe.IsTree ∧ Nat.card H.verts = k}

noncomputable def CambieJookenWagnerQ19.subtreeCount {V : Type} (G : SimpleGraph V)
    (k : ℕ) : ℕ :=
  Nat.card (CambieJookenWagnerQ19.SubtreesOfOrder G k)

noncomputable def CambieJookenWagnerQ19.totalSubtreeCount {V : Type} (G : SimpleGraph V) : ℕ :=
  ∑ k ∈ Finset.Icc 1 (Nat.card V), CambieJookenWagnerQ19.subtreeCount G k

noncomputable def CambieJookenWagnerQ19.totalSubtreeOrder {V : Type} (G : SimpleGraph V) : ℕ :=
  ∑ k ∈ Finset.Icc 1 (Nat.card V), k * CambieJookenWagnerQ19.subtreeCount G k

/-- The mean vertex count over all tree subgraphs. -/
noncomputable def CambieJookenWagnerQ19.meanSubtreeOrder {V : Type} (G : SimpleGraph V) : ℚ :=
  (CambieJookenWagnerQ19.totalSubtreeOrder G : ℚ) /
    (CambieJookenWagnerQ19.totalSubtreeCount G : ℚ)

/-- Vertex sets that induce a connected graph. -/
abbrev CambieJookenWagnerQ19.ConnectedSets {V : Type} (G : SimpleGraph V) :=
  {S : Set V // (G.induce S).Connected}

/-- The mean size of a connected induced vertex set. -/
noncomputable def CambieJookenWagnerQ19.meanConnectedOrder {V : Type} [Finite V]
    (G : SimpleGraph V) : ℚ := by
  letI : Fintype (CambieJookenWagnerQ19.ConnectedSets G) := Fintype.ofFinite _
  exact (↑(∑ S : CambieJookenWagnerQ19.ConnectedSets G, Nat.card S.val) : ℚ) /
    (Nat.card (CambieJookenWagnerQ19.ConnectedSets G) : ℚ)

/-- Question 1.9 of Cambie, Jooken and Wagner. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) (finiteV : Finite V) (G : SimpleGraph V),
    G.Connected →
      @CambieJookenWagnerQ19.meanConnectedOrder V finiteV G ≤
        CambieJookenWagnerQ19.meanSubtreeOrder G
