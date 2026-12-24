import Pelers.Funs

open Aeneas Aeneas.Std Result

namespace pelers.kernel.style

theorem take_succ_eq (l : List U8) (i : Nat) (h : i < l.length) :
    l.take (i + 1) = l.take i ++ [l[i]] := by
  rw [List.take_add_one, List.getElem?_eq_getElem h]; rfl

/-! ## Class names -/

/-- Closes the goals of one class-list step: the length bound and that every byte is allowed. -/
macro "close_cls" : tactic => `(tactic| (
  refine ⟨by simp_all only [alloc.vec.Vec.length, List.length_append, List.length_singleton]; scalar_tac,
    fun c hc => ?_⟩
  simp_all only [List.mem_append, List.mem_singleton]
  first | (rcases hc with h | h <;> simp_all) | simp_all))

def ClassByte (b : U8) : Bool :=
  decide ((97 ≤ b.val ∧ b.val ≤ 122) ∨ (65 ≤ b.val ∧ b.val ≤ 90) ∨ (48 ≤ b.val ∧ b.val ≤ 57) ∨
    b.val = 95 ∨ b.val = 45)

@[step]
theorem is_class_byte_spec (b : U8) : is_class_byte b ⦃ r => r = ClassByte b ⦄ := by
  unfold is_class_byte ClassByte
  split_ifs <;> simp_all [UScalar.eq_equiv] <;> (rw [Bool.eq_iff_iff]; simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]; omega)

theorem class_list_loop_spec (raw : Slice U8) (out : alloc.vec.Vec U8) (gap : Bool) (i : Usize)
    (hmax : 2 * raw.length ≤ Usize.max) (hi : i.val ≤ raw.length)
    (hlen : out.length ≤ 2 * i.val) (hout : ∀ c ∈ out.val, ClassByte c = true ∨ c.val = 32) :
    class_list_loop raw out gap i ⦃ r => ∀ c ∈ r.val, ClassByte c = true ∨ c.val = 32 ⦄ := by
  unfold class_list_loop
  apply loop.spec_decr_nat (fun p => raw.length - p.2.2.val)
    (fun p => p.2.2.val ≤ raw.length ∧ p.1.length ≤ 2 * p.2.2.val ∧
      ∀ c ∈ p.1.val, ClassByte c = true ∨ c.val = 32)
  · rintro ⟨out, gap, i⟩ ⟨hi, hlen, hout⟩
    simp only at hi hlen hout
    unfold class_list_loop.body
    step*
    apply WP.spec_bind (Pₘ := fun p => p.1.length ≤ out.length + 2 ∧
      ∀ c ∈ p.1.val, ClassByte c = true ∨ c.val = 32)
    · split
      · step*
        apply WP.spec_bind (Pₘ := fun o => o.length ≤ out.length + 1 ∧
          ∀ c ∈ o.val, ClassByte c = true ∨ c.val = 32)
        · split
          · step*
            close_cls
          · step* <;> first | close_cls | exact ⟨by omega, hout⟩
        · rintro out2 ⟨h1, h2⟩
          step*
          close_cls
      · simp_all
    · rintro ⟨out1, gap1⟩ ⟨hl1, ho1⟩
      step*
      all_goals first
      | scalar_tac
      | (refine ⟨by scalar_tac, ?_, by scalar_tac⟩
         refine ⟨by simp_all only [List.length_append, List.length_singleton]; scalar_tac, ?_⟩
         intro c hc
         simp_all only [List.mem_append, List.mem_singleton]
         rcases hc with (h | h) | h <;> simp_all)
      | (refine ⟨by scalar_tac, ?_, by scalar_tac⟩
         refine ⟨by simp_all only [List.length_append, List.length_singleton]; scalar_tac, ?_⟩
         intro c hc
         simp_all only [List.mem_append, List.mem_singleton]
         rcases hc with h | h <;> simp_all)
      | (refine ⟨by scalar_tac, ⟨by scalar_tac, hout⟩, by scalar_tac⟩)
      | simp_all
  · exact ⟨hi, hlen, hout⟩

/-- **Class names.** Every byte of the output is a class byte (`a-z`, `A-Z`, `0-9`, `_`, `-`)
or a space, so the result can only add whole class names to the attribute. -/
theorem class_list_safe (raw : Slice U8) (hmax : 2 * raw.length ≤ Usize.max) :
    class_list raw ⦃ r => ∀ c ∈ r.val, ClassByte c = true ∨ c.val = 32 ⦄ := by
  unfold class_list
  apply class_list_loop_spec <;> simp_all

/-! ## Declarations -/

theorem push_declaration_loop0_spec (prop : Slice U8) (out : alloc.vec.Vec U8) (i : Usize)
    (base : List U8) (hmax : base.length + prop.length ≤ Usize.max) (hi : i.val ≤ prop.length)
    (hout : out.val = base ++ prop.val.take i.val) :
    push_declaration_loop0 out prop i ⦃ r => r.val = base ++ prop.val ⦄ := by
  unfold push_declaration_loop0
  apply loop.spec_decr_nat (fun p => prop.length - p.2.val)
    (fun p => p.2.val ≤ prop.length ∧ p.1.val = base ++ prop.val.take p.2.val)
  · rintro ⟨out, i⟩ ⟨hi, hout⟩
    simp only at hi hout
    unfold push_declaration_loop0.body
    step*
    · simp_all only [List.length_append, List.length_take]; scalar_tac
    · refine ⟨by scalar_tac, ?_, by scalar_tac⟩
      rw [out1_post, hout, show i3.val = i.val + 1 by scalar_tac,
        take_succ_eq prop.val i.val (by scalar_tac)]
      simp_all
    · have : i.val = prop.length := by scalar_tac
      simp_all
  · exact ⟨hi, hout⟩

theorem push_declaration_loop1_spec (value : Slice U8) (out : alloc.vec.Vec U8) (j : Usize)
    (base : List U8) (hmax : base.length + value.length ≤ Usize.max) (hj : j.val ≤ value.length)
    (hout : out.val = base ++ value.val.take j.val) :
    push_declaration_loop1 out value j ⦃ r => r.val = base ++ value.val ⦄ := by
  unfold push_declaration_loop1
  apply loop.spec_decr_nat (fun p => value.length - p.2.val)
    (fun p => p.2.val ≤ value.length ∧ p.1.val = base ++ value.val.take p.2.val)
  · rintro ⟨out, j⟩ ⟨hj, hout⟩
    simp only at hj hout
    unfold push_declaration_loop1.body
    step*
    · simp_all only [List.length_append, List.length_take]; scalar_tac
    · refine ⟨by scalar_tac, ?_, by scalar_tac⟩
      rw [out1_post, hout, show j1.val = j.val + 1 by scalar_tac,
        take_succ_eq value.val j.val (by scalar_tac)]
      simp_all
    · have : j.val = value.length := by scalar_tac
      simp_all
  · exact ⟨hj, hout⟩

/-- The bytes of one declaration, `prop:value;`. -/
def decl (p v : List U8) : List U8 := p ++ [58#u8] ++ v ++ [59#u8]

@[step]
theorem push_declaration_spec (out : alloc.vec.Vec U8) (prop value : Slice U8)
    (hmax : out.length + prop.length + value.length + 2 ≤ Usize.max) :
    push_declaration out prop value ⦃ r => r.val = out.val ++ decl prop.val value.val ⦄ := by
  unfold push_declaration
  simp only [alloc.vec.Vec.length] at hmax
  step with push_declaration_loop0_spec prop out 0#usize out.val (by scalar_tac) (by simp) (by simp)
  step
  step with push_declaration_loop1_spec value out2 0#usize out2.val
    (by simp_all only [alloc.vec.Vec.length, List.length_append, List.length_singleton]; scalar_tac)
    (by simp) (by simp)
  step
  · simp_all only [List.length_append, List.length_singleton]; scalar_tac
  rw [r_post, out3_post, out2_post, out1_post]
  simp [decl]

/-! ## The value filter -/

def Lower (b : U8) : Nat := if 65 ≤ b.val ∧ b.val ≤ 90 then b.val + 32 else b.val

@[step]
theorem to_lower_spec (b : U8) : to_lower b ⦃ r => r.val = Lower b ⦄ := by
  unfold to_lower Lower
  split_ifs <;> step*

/-- Tab, line feed, vertical tab, form feed, carriage return and space. -/
def Space (b : U8) : Prop := b.val = 32 ∨ (9 ≤ b.val ∧ b.val ≤ 13)

@[step]
theorem is_space_spec (b : U8) : is_space b ⦃ r => (r = true ↔ Space b) ⦄ := by
  unfold is_space Space
  split_ifs <;> simp_all [UScalar.eq_equiv] <;> omega

/-- `<`, `>`, `{`, `}`, `;` and `\`. -/
def Breaks (b : U8) : Prop :=
  b.val = 60 ∨ b.val = 62 ∨ b.val = 123 ∨ b.val = 125 ∨ b.val = 59 ∨ b.val = 92

@[step]
theorem breaks_declaration_spec (b : U8) : breaks_declaration b ⦃ r => (r = true ↔ Breaks b) ⦄ := by
  unfold breaks_declaration Breaks
  split_ifs <;> simp_all [UScalar.eq_equiv] <;> omega

/-- `l[a..]` starts with `w`, ignoring ASCII case (`w` is lowercase). -/
def WordAt (l : List U8) (a : Nat) (w : List Nat) : Prop :=
  a + w.length ≤ l.length ∧ ∀ k < w.length, Lower l[a + k]! = w[k]!

theorem forall_lt_succ' (i : Nat) (P : Nat → Prop) :
    (∀ j < i + 1, P j) ↔ (∀ j < i, P j) ∧ P i := by
  constructor
  · intro h; exact ⟨fun j hj => h j (by omega), h i (by omega)⟩
  · rintro ⟨h, hi⟩ j hj
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with h' | h'
    · exact h j h'
    · exact h' ▸ hi

theorem word_at_loop_spec (bytes : Slice U8) (a : Usize) (word : Slice U8) (same : Bool) (i : Usize)
    (hi : i.val ≤ word.length) (hb : a.val + word.length ≤ bytes.length)
    (hs : same = true ↔ ∀ k < i.val, Lower bytes.val[a.val + k]! = word.val[k]!.val) :
    word_at_loop bytes a word same i ⦃ r =>
      r = true ↔ ∀ k < word.length, Lower bytes.val[a.val + k]! = word.val[k]!.val ⦄ := by
  unfold word_at_loop
  apply loop.spec_decr_nat (fun p => word.length - p.2.val)
    (fun p => p.2.val ≤ word.length ∧
      (p.1 = true ↔ ∀ k < p.2.val, Lower bytes.val[a.val + k]! = word.val[k]!.val))
  · rintro ⟨same, i⟩ ⟨hi, hs⟩
    simp only at hi hs
    unfold word_at_loop.body
    dsimp only
    split
    · have hlt : a.val + i.val < bytes.val.length := by scalar_tac
      have hgb : bytes.val[a.val + i.val]! = bytes.val[a.val + i.val] := getElem!_pos bytes.val (a.val + i.val) hlt
      have hgw : word.val[i.val]! = word.val[i.val] := getElem!_pos _ _ (by scalar_tac)
      have hext := forall_lt_succ' i.val (fun k => Lower bytes.val[a.val + k]! = word.val[k]!.val)
      step*
      split <;> step* <;> refine ⟨by scalar_tac, ?_, by scalar_tac⟩
      all_goals
        have hL : Lower i3 = Lower bytes.val[a.val + i.val]! := by
          have he : bytes.val[i2.val] = bytes.val[a.val + i.val] := by
            simp only [i2_post]
          rw [hgb, i3_post, he]
        rw [show i6.val = i.val + 1 by scalar_tac, hext, ← hL, hgw]
        simp_all [UScalar.eq_equiv]
      all_goals first | (intro _; assumption) | (intro _; rfl) | grind
    · step*
  · exact ⟨hi, hs⟩

@[step]
theorem word_at_spec (bytes : Slice U8) (a : Usize) (word : Slice U8) :
    word_at bytes a word ⦃ r => (r = true ↔ WordAt bytes.val a.val (word.val.map (·.val))) ⦄ := by
  unfold word_at WordAt
  dsimp only
  split
  · simp only [WP.spec_ok, Bool.false_eq_true, false_iff, not_and]
    intro h; scalar_tac
  · step*
    apply WP.spec_mono (word_at_loop_spec bytes a word true 0#usize (by simp) (by scalar_tac) (by simp))
    intro r hr; rw [hr]
    simp only [List.length_map]
    constructor
    · intro h; refine ⟨by scalar_tac, fun k hk => ?_⟩
      rw [h k hk]
      have hk' : k < word.val.length := by scalar_tac
      simp [getElem!_pos, hk']
    · rintro ⟨_, h⟩ k hk
      rw [h k hk]
      have hk' : k < word.val.length := by scalar_tac
      simp [getElem!_pos, hk']

/-- `l[a..]` is ASCII whitespace followed by `(`. -/
def OpensCall (l : List U8) (a : Nat) : Prop :=
  ∃ j, a ≤ j ∧ j < l.length ∧ (∀ k, a ≤ k → k < j → Space l[k]!) ∧ l[j]!.val = 40

theorem opens_call_loop_spec (bytes : Slice U8) (a j : Usize) (skipping : Bool)
    (hj : a.val ≤ j.val ∧ j.val ≤ bytes.length) (hsp : ∀ k, a.val ≤ k → k < j.val → Space bytes.val[k]!)
    (hstop : skipping = false → j.val < bytes.length ∧ ¬ Space bytes.val[j.val]!) :
    opens_call_loop bytes j skipping ⦃ r => a.val ≤ r.val ∧ r.val ≤ bytes.length ∧
      (∀ k, a.val ≤ k → k < r.val → Space bytes.val[k]!) ∧
      (r.val < bytes.length → ¬ Space bytes.val[r.val]!) ⦄ := by
  unfold opens_call_loop
  apply loop.spec_decr_nat (fun p => 2 * (bytes.length - p.1.val) + (if p.2 then 1 else 0))
    (fun p => (a.val ≤ p.1.val ∧ p.1.val ≤ bytes.length) ∧
      (∀ k, a.val ≤ k → k < p.1.val → Space bytes.val[k]!) ∧
      (p.2 = false → p.1.val < bytes.length ∧ ¬ Space bytes.val[p.1.val]!))
  · rintro ⟨j, skipping⟩ ⟨hj, hsp, hstop⟩
    simp only at hj hsp hstop
    unfold opens_call_loop.body
    dsimp only
    step*
    all_goals first
      | (refine ⟨?_, ?_, fun k h1 h2 => ?_, ?_, ?_⟩
         · scalar_tac
         · scalar_tac
         · rcases Nat.lt_or_ge k j.val with h | h
           · exact hsp k h1 h
           · have hk : k = j.val := by scalar_tac
             subst hk; rw [getElem!_pos bytes.val _ (by scalar_tac)]; simp_all
         · simp_all
         · scalar_tac)
      | (refine ⟨hj.1, hj.2, hsp, fun _ => ⟨?_, ?_⟩, ?_⟩
         · scalar_tac
         · rw [getElem!_pos bytes.val j.val (by scalar_tac)]
           simp_all
         · simp)
      | (refine ⟨hj.1, hj.2, hsp, fun h => ?_⟩; scalar_tac)
      | (have := hstop (by simp_all); exact ⟨hj.1, hj.2, hsp, fun _ => this.2⟩)
  · exact ⟨hj, hsp, hstop⟩

@[step]
theorem opens_call_spec (bytes : Slice U8) (a : Usize) (h : a.val ≤ bytes.length) :
    opens_call bytes a ⦃ r => (r = true ↔ OpensCall bytes.val a.val) ⦄ := by
  unfold opens_call
  step with opens_call_loop_spec bytes a a true ⟨le_refl _, h⟩ (fun k h1 h2 => by omega) (by simp)
  have h1 := j_post; have h2 := j_post1; have hsp := j_post2; have hstop := j_post3
  unfold OpensCall
  split
  · step*
    constructor
    · intro hr
      refine ⟨j.val, h1, by scalar_tac, hsp, ?_⟩
      rw [getElem!_pos bytes.val j.val (by scalar_tac)]
      simp_all [UScalar.eq_equiv]
    · rintro ⟨j', hj1, hj2, hsp', h40⟩
      have hj : j' = j.val := by
        rcases Nat.lt_trichotomy j' j.val with hlt | heq | hgt
        · have := hsp j' hj1 hlt
          unfold Space at this; omega
        · exact heq
        · have := hsp' j.val h1 hgt
          exact absurd this (hstop (by scalar_tac))
      subst hj
      rw [getElem!_pos bytes.val j.val (by scalar_tac)] at h40
      simp_all [UScalar.eq_equiv]
  · simp only [WP.spec_ok, Bool.false_eq_true, false_iff, not_exists, not_and]
    intro j' hj1 hj2 hsp' h40
    have := hsp j' hj1 (by scalar_tac)
    unfold Space at this; omega

def urlW : List Nat := [117, 114, 108]
def expressionW : List Nat := [101, 120, 112, 114, 101, 115, 115, 105, 111, 110]
def javascriptW : List Nat := [106, 97, 118, 97, 115, 99, 114, 105, 112, 116, 58]
def importW : List Nat := [64, 105, 109, 112, 111, 114, 116]
def imageSetW : List Nat := [105, 109, 97, 103, 101, 45, 115, 101, 116]
def commentW : List Nat := [47, 42]

theorem words_spell :
    urlW = "url".toList.map Char.toNat ∧ expressionW = "expression".toList.map Char.toNat ∧
    javascriptW = "javascript:".toList.map Char.toNat ∧ importW = "@import".toList.map Char.toNat ∧
    imageSetW = "image-set".toList.map Char.toNat ∧ commentW = "/*".toList.map Char.toNat := by
  decide

theorem lit_url (h) : (Array.make 3#usize [117#u8, 114#u8, 108#u8] h).to_slice.val.map (fun x => x.val) = urlW := rfl
theorem lit_expression (h) : (Array.make 10#usize [101#u8, 120#u8, 112#u8, 114#u8, 101#u8, 115#u8, 115#u8, 105#u8,
    111#u8, 110#u8] h).to_slice.val.map (fun x => x.val) = expressionW := rfl
theorem lit_javascript (h) : (Array.make 11#usize [106#u8, 97#u8, 118#u8, 97#u8, 115#u8, 99#u8, 114#u8, 105#u8,
    112#u8, 116#u8, 58#u8] h).to_slice.val.map (fun x => x.val) = javascriptW := rfl
theorem lit_import (h) : (Array.make 7#usize [64#u8, 105#u8, 109#u8, 112#u8, 111#u8, 114#u8, 116#u8] h).to_slice.val.map
    (fun x => x.val) = importW := rfl
theorem lit_image_set (h) : (Array.make 9#usize [105#u8, 109#u8, 97#u8, 103#u8, 101#u8, 45#u8, 115#u8, 101#u8,
    116#u8] h).to_slice.val.map (fun x => x.val) = imageSetW := rfl
theorem lit_comment (h) : (Array.make 2#usize [47#u8, 42#u8] h).to_slice.val.map (fun x => x.val) = commentW := rfl

/-- A denied pattern starts at `l[i]`: `url` or `expression` followed by whitespace and `(`,
or `javascript:`, `@import`, `image-set` or `/*`, in any ASCII case. -/
def DeniedAt (l : List U8) (i : Nat) : Prop :=
  (WordAt l i urlW ∧ OpensCall l (i + 3)) ∨ (WordAt l i expressionW ∧ OpensCall l (i + 10)) ∨
    WordAt l i javascriptW ∨ WordAt l i importW ∨ WordAt l i imageSetW ∨ WordAt l i commentW

@[step]
theorem denied_at_spec (bytes : Slice U8) (i : Usize) :
    denied_at bytes i ⦃ r => (r = true ↔ DeniedAt bytes.val i.val) ⦄ := by
  unfold denied_at DeniedAt
  step*
  all_goals
    subst_vars
    simp only [lit_url, lit_expression, lit_javascript, lit_import, lit_image_set, lit_comment] at *
  all_goals first
    | (simp only [WordAt, urlW, expressionW, List.length_cons, List.length_nil] at *; scalar_tac)
    | (simp_all; done)

theorem unsafe_value_loop_spec (bytes : Slice U8) (found : Bool) (i : Usize) (hi : i.val ≤ bytes.length)
    (hf : found = true ↔ ∃ k < i.val, Breaks bytes.val[k]! ∨ DeniedAt bytes.val k) :
    unsafe_value_loop bytes found i ⦃ r =>
      r = true ↔ ∃ k < bytes.length, Breaks bytes.val[k]! ∨ DeniedAt bytes.val k ⦄ := by
  unfold unsafe_value_loop
  apply loop.spec_decr_nat (fun p => bytes.length - p.2.val)
    (fun p => p.2.val ≤ bytes.length ∧
      (p.1 = true ↔ ∃ k < p.2.val, Breaks bytes.val[k]! ∨ DeniedAt bytes.val k))
  · rintro ⟨found, i⟩ ⟨hi, hf⟩
    simp only at hi hf
    unfold unsafe_value_loop.body
    dsimp only
    split
    · have hg : bytes.val[i.val]! = bytes.val[i.val] := getElem!_pos bytes.val i.val (by scalar_tac)
      have hext : (∃ k < i.val + 1, Breaks bytes.val[k]! ∨ DeniedAt bytes.val k) ↔
          (∃ k < i.val, Breaks bytes.val[k]! ∨ DeniedAt bytes.val k) ∨
            Breaks bytes.val[i.val]! ∨ DeniedAt bytes.val i.val := by
        constructor
        · rintro ⟨k, hk, h⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hk | hk
          · exact Or.inl ⟨k, hk, h⟩
          · subst hk; exact Or.inr h
        · rintro (⟨k, hk, h⟩ | h)
          · exact ⟨k, by omega, h⟩
          · exact ⟨i.val, by omega, h⟩
      step*
      apply WP.spec_bind (Pₘ := fun r => (r = true ↔ found = true ∨ Breaks bytes.val[i.val]! ∨
        DeniedAt bytes.val i.val))
      · split
        · simp only [WP.spec_ok, true_iff, hg]
          rename_i hb
          exact Or.inr (Or.inl (by have := b_post.mp hb; rw [i2_post] at this; exact this))
        · step*
          all_goals first
            | (simp only [WP.spec_ok, true_iff]; exact Or.inr (Or.inr (by simp_all)))
            | (have nb : ¬ Breaks bytes.val[i.val] := fun h => by
                 have := b_post.mpr (by rw [i2_post]; exact h); simp_all
               have nd : ¬ DeniedAt bytes.val i.val := fun h => by have := b1_post.mpr h; simp_all
               rw [hg]
               exact ⟨Or.inl, fun h => by rcases h with h | h | h <;> first | exact h | exact absurd h nb | exact absurd h nd⟩)
      · intro found1 hf1
        step*
        refine ⟨by scalar_tac, ?_, by scalar_tac⟩
        rw [show i3.val = i.val + 1 by scalar_tac, hext, hf1, hf]
    · step*
  · exact ⟨hi, hf⟩

/-- **The value filter.** `unsafe_value` is true exactly when some byte breaks the declaration
(`<`, `>`, `{`, `}`, `;`, `\`) or a denied pattern starts there. -/
theorem unsafe_value_spec (bytes : Slice U8) :
    unsafe_value bytes ⦃ r =>
      r = true ↔ ∃ k < bytes.length, Breaks bytes.val[k]! ∨ DeniedAt bytes.val k ⦄ := by
  unfold unsafe_value
  apply unsafe_value_loop_spec <;> simp

/-- **Accepted values.** A value the filter keeps has no byte that breaks a declaration and
no denied pattern anywhere. -/
theorem accepted_value_safe (bytes : Slice U8) :
    unsafe_value bytes ⦃ r => r = false →
      ∀ c ∈ bytes.val, ¬ Breaks c ∧ ∀ k < bytes.length, ¬ DeniedAt bytes.val k ⦄ := by
  apply WP.spec_mono (unsafe_value_spec bytes)
  intro r hr hf c hc
  rw [hf] at hr
  obtain ⟨k, hk, rfl⟩ := List.getElem_of_mem hc
  refine ⟨fun hb => ?_, fun j hj hd => ?_⟩
  · have := hr.mpr ⟨k, hk, Or.inl (by rw [getElem!_pos bytes.val k hk]; exact hb)⟩
    simp at this
  · have := hr.mpr ⟨j, hj, Or.inr hd⟩
    simp at this

/-- An accepted value holds no `;`, so `declarations_split` applies to every value the filter
keeps. -/
theorem accepted_value_no_semicolon (bytes : Slice U8) :
    unsafe_value bytes ⦃ r => r = false → 59#u8 ∉ bytes.val ⦄ := by
  apply WP.spec_mono (accepted_value_safe bytes)
  intro r h hf hc
  exact (h hf _ hc).1 (by simp [Breaks])

/-! ## Joined declarations -/

/-- A written declaration without its `;`. -/
def piece (d : List U8 × List U8) : List U8 := d.1 ++ 58#u8 :: d.2

theorem decl_eq (p v rest : List U8) : decl p v ++ rest = piece (p, v) ++ 59#u8 :: rest := by
  simp [decl, piece]

/-- **Declarations split back.** When no property holds `:` or `;` and no value holds `;`, the
written style splits at `;` into exactly the declarations (plus the empty tail after the last
`;`), and each splits at its first `:` into its property and value. -/
theorem declarations_split (ds : List (List U8 × List U8))
    (hv : ∀ d ∈ ds, 59#u8 ∉ d.1 ∧ 59#u8 ∉ d.2) :
    (ds.flatMap (fun d => decl d.1 d.2)).splitOn 59#u8 = ds.map piece ++ [[]] := by
  induction ds with
  | nil => simp [List.splitOn_nil]
  | cons d ds ih =>
    have hd := hv d (by simp)
    rw [List.flatMap_cons, decl_eq, List.splitOn_append_cons_self_of_not_mem, ih]
    · simp
    · intro d' hd'; exact hv d' (by simp [hd'])
    · simp [piece, hd.1, hd.2]

theorem piece_unique (p v p' v' : List U8) (hp : 58#u8 ∉ p) (hp' : 58#u8 ∉ p')
    (h : piece (p, v) = piece (p', v')) : p = p' ∧ v = v' := by
  induction p generalizing p' with
  | nil =>
    cases p' with
    | nil => simp_all [piece]
    | cons c p' => simp [piece] at h; exact absurd (List.mem_cons_self ..) (h.1 ▸ hp')
  | cons c p ih =>
    cases p' with
    | nil => simp [piece] at h; exact absurd (List.mem_cons_self ..) (h.1 ▸ hp)
    | cons c' p' =>
      simp only [piece, List.cons_append, List.cons.injEq] at h
      have := ih p' (by simp_all) (by simp_all) (by simp [piece, h.2])
      simp_all

/-! ## Attribute escape -/

/-- ASCII control characters XML 1.0 does not allow, and DEL. -/
def InvalidXml (b : U8) : Prop := (b.val < 32 ∧ b.val ≠ 9 ∧ b.val ≠ 10 ∧ b.val ≠ 13) ∨ b.val = 127

instance (b : U8) : Decidable (InvalidXml b) := by unfold InvalidXml; infer_instance

@[step]
theorem invalid_xml_byte_spec (b : U8) : invalid_xml_byte b ⦃ r => (r = true ↔ InvalidXml b) ⦄ := by
  unfold invalid_xml_byte InvalidXml
  split_ifs <;> simp_all [UScalar.eq_equiv] <;> omega

/-- The list starts with the UTF-8 encoding of U+FFFE or U+FFFF. -/
def NonChar : List U8 → Bool
  | a :: b :: c :: _ => decide (a.val = 239) && decide (b.val = 191) && (decide (c.val = 190) || decide (c.val = 191))
  | _ => false

/-- The text with U+FFFE, U+FFFF and the invalid ASCII characters removed. -/
def clean : List U8 → List U8
  | [] => []
  | a :: rest =>
    if NonChar (a :: rest) then clean (rest.drop 2)
    else (if InvalidXml a then [] else [a]) ++ clean rest
termination_by l => l.length
decreasing_by all_goals (simp; try omega)

/-- The replacement of one byte: `&amp;`, `&lt;`, `&gt;`, `&quot;`, or the byte itself. -/
def entity (b : U8) : List U8 :=
  if b.val = 38 then [38#u8, 97#u8, 109#u8, 112#u8, 59#u8]
  else if b.val = 60 then [38#u8, 108#u8, 116#u8, 59#u8]
  else if b.val = 62 then [38#u8, 103#u8, 116#u8, 59#u8]
  else if b.val = 34 then [38#u8, 113#u8, 117#u8, 111#u8, 116#u8, 59#u8]
  else [b]

theorem nonchar_drop (l : List U8) (i : Nat) :
    NonChar (l.drop i) = (decide (i + 2 < l.length) && decide (l[i]!.val = 239) &&
      decide (l[i + 1]!.val = 191) && (decide (l[i + 2]!.val = 190) || decide (l[i + 2]!.val = 191))) := by
  by_cases h : i + 2 < l.length
  · rw [List.drop_eq_getElem_cons (by omega), List.drop_eq_getElem_cons (by omega),
      List.drop_eq_getElem_cons h]
    simp [NonChar, getElem!_pos, h, show i < l.length by omega, show i + 1 < l.length by omega]
  · have hl : (l.drop i).length ≤ 2 := by simp; omega
    simp only [h, decide_false, Bool.false_and]
    match hm : l.drop i with
    | [] => rfl
    | [_] => rfl
    | [_, _] => rfl
    | _ :: _ :: _ :: _ => simp [hm] at hl

theorem clean_drop (l : List U8) (i : Nat) (hi : i < l.length) :
    clean (l.drop i) = if NonChar (l.drop i) then clean (l.drop (i + 3))
      else (if InvalidXml l[i] then [] else [l[i]]) ++ clean (l.drop (i + 1)) := by
  conv => lhs; rw [List.drop_eq_getElem_cons hi]
  rw [clean, ← List.drop_eq_getElem_cons hi, List.drop_drop]

theorem keep_amp (b : U8) (h : b.val = 38) :
    (if InvalidXml b then [] else [b]).flatMap entity = [38#u8, 97#u8, 109#u8, 112#u8, 59#u8] := by
  simp [InvalidXml, entity, h]

theorem keep_lt (b : U8) (h : b.val = 60) :
    (if InvalidXml b then [] else [b]).flatMap entity = [38#u8, 108#u8, 116#u8, 59#u8] := by
  simp [InvalidXml, entity, h]

theorem keep_gt (b : U8) (h : b.val = 62) :
    (if InvalidXml b then [] else [b]).flatMap entity = [38#u8, 103#u8, 116#u8, 59#u8] := by
  simp [InvalidXml, entity, h]

theorem keep_quot (b : U8) (h : b.val = 34) :
    (if InvalidXml b then [] else [b]).flatMap entity = [38#u8, 113#u8, 117#u8, 111#u8, 116#u8, 59#u8] := by
  simp [InvalidXml, entity, h]

theorem keep_plain (b : U8) (h1 : ¬ b.val = 38) (h2 : ¬ b.val = 60) (h3 : ¬ b.val = 62) (h4 : ¬ b.val = 34) :
    (if InvalidXml b then [] else [b]).flatMap entity = if InvalidXml b then [] else [b] := by
  split <;> simp [entity, h1, h2, h3, h4]

theorem nonchar_len (l : List U8) (i : Nat) (h : NonChar (l.drop i) = true) : i + 3 ≤ l.length := by
  rw [nonchar_drop] at h; simp at h; omega

@[step]
theorem noncharacter_at_spec (bytes : Slice U8) (i : Usize) (h : i.val + 2 ≤ Usize.max) :
    noncharacter_at bytes i ⦃ r => r = NonChar (bytes.val.drop i.val) ⦄ := by
  unfold noncharacter_at
  rw [nonchar_drop]
  by_cases h2 : i.val + 2 < bytes.length
  · rw [getElem!_pos bytes.val i.val (by scalar_tac), getElem!_pos bytes.val (i.val + 1) (by scalar_tac),
      getElem!_pos bytes.val (i.val + 2) (by scalar_tac)]
    simp only [show i.val + 2 < bytes.val.length by scalar_tac, decide_true, Bool.true_and]
    step*
    all_goals simp_all [UScalar.eq_equiv]
  · step*

theorem escape_attribute_loop_spec (bytes : Slice U8) (out : alloc.vec.Vec U8) (i : Usize)
    (hmax : 6 * bytes.length ≤ Usize.max) (hi : i.val ≤ bytes.length) (hlen : out.length ≤ 6 * i.val)
    (hout : out.val ++ (clean (bytes.val.drop i.val)).flatMap entity = (clean bytes.val).flatMap entity) :
    escape_attribute_loop bytes out i ⦃ r => r.val = (clean bytes.val).flatMap entity ⦄ := by
  unfold escape_attribute_loop
  apply loop.spec_decr_nat (fun p => bytes.length - p.2.val)
    (fun p => p.2.val ≤ bytes.length ∧ p.1.length ≤ 6 * p.2.val ∧
      p.1.val ++ (clean (bytes.val.drop p.2.val)).flatMap entity = (clean bytes.val).flatMap entity)
  · rintro ⟨out, i⟩ ⟨hi, hlen, hout⟩
    simp only at hi hlen hout
    unfold escape_attribute_loop.body
    dsimp only
    split
    · have hcd := clean_drop bytes.val i.val (by scalar_tac)
      step*
      · have := nonchar_len bytes.val i.val (by simp_all)
        refine ⟨by scalar_tac, by scalar_tac, ?_, by scalar_tac⟩
        rw [show i2.val = i.val + 3 by scalar_tac, ← hout, hcd]
        simp_all
      · apply WP.spec_bind (Pₘ := fun o => o.val = out.val ++ (if InvalidXml byte then [] else [byte]).flatMap entity ∧
          o.length ≤ out.length + 6)
        · have hlo : out.length + 6 ≤ Usize.max := by scalar_tac
          subst byte_post
          step*
          all_goals first
            | (simp_all only [alloc.vec.Vec.length, List.length_append, List.length_cons, List.length_nil]; scalar_tac)
            | (refine ⟨?_, ?_⟩
               · simp only [UScalar.eq_equiv, UScalar.neq_to_neq_val] at *
                 simp_all [keep_amp, keep_lt, keep_gt, keep_quot, keep_plain] <;> (unfold entity; grind)
               · simp_all only [alloc.vec.Vec.length, List.length_append, List.length_cons, List.length_nil]
                 scalar_tac)
        · rintro out1 ⟨ho1, hl1⟩
          step*
          refine ⟨by scalar_tac, by scalar_tac, ?_, by scalar_tac⟩
          rw [show i2.val = i.val + 1 by scalar_tac, ← hout, hcd, ho1]
          have hnb : NonChar (bytes.val.drop i.val) = false := by simp_all
          simp only [hnb, Bool.false_eq_true, ite_false, List.flatMap_append, List.append_assoc, byte_post]
    · step*
      have : bytes.val.drop i.val = [] := List.drop_eq_nil_of_le (by scalar_tac)
      simp_all [clean]
  · exact ⟨hi, hlen, hout⟩

/-- **Attribute escape.** The output is the input with U+FFFE, U+FFFF and the ASCII characters
XML does not allow removed, and each `&`, `<`, `>` and `"` replaced by its entity. It holds no
`"`, `<` or `>`, so it can never end the attribute or open a tag. -/
theorem escape_attribute_safe (bytes : Slice U8) (hmax : 6 * bytes.length ≤ Usize.max) :
    escape_attribute bytes ⦃ r => r.val = (clean bytes.val).flatMap entity ∧
      ∀ c ∈ r.val, c.val ≠ 34 ∧ c.val ≠ 60 ∧ c.val ≠ 62 ⦄ := by
  unfold escape_attribute
  apply WP.spec_mono (escape_attribute_loop_spec bytes (alloc.vec.Vec.new U8) 0#usize hmax (by simp)
    (by simp) (by simp))
  intro r hr
  refine ⟨hr, fun c hc => ?_⟩
  rw [hr, List.mem_flatMap] at hc
  obtain ⟨b, -, hb⟩ := hc
  unfold entity at hb
  split_ifs at hb <;> simp at hb <;> rcases hb with h | h | h | h | h | h <;>
    first | (subst h; decide) | simp_all

end pelers.kernel.style
