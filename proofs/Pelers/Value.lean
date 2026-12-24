import Pelers.Style

open Aeneas Aeneas.Std Result

namespace pelers.kernel.style

/-! ## Property allowlist -/

theorem bytes_equal_loop_spec (a b : Slice U8) (same : Bool) (i : Usize)
    (hi : i.val ≤ a.length) (hab : a.length = b.length)
    (hs : same = true ↔ ∀ k < i.val, a.val[k]! = b.val[k]!) :
    bytes_equal_loop a b same i ⦃ r => r = true ↔ ∀ k < a.length, a.val[k]! = b.val[k]! ⦄ := by
  unfold bytes_equal_loop
  apply loop.spec_decr_nat (fun p => a.length - p.2.val)
    (fun p => p.2.val ≤ a.length ∧ (p.1 = true ↔ ∀ k < p.2.val, a.val[k]! = b.val[k]!))
  · rintro ⟨same, i⟩ ⟨hi, hs⟩
    simp only at hi hs
    unfold bytes_equal_loop.body
    dsimp only
    split
    · have hga : a.val[i.val]! = a.val[i.val] := getElem!_pos a.val i.val (by scalar_tac)
      have hgb : b.val[i.val]! = b.val[i.val] := getElem!_pos b.val i.val (by scalar_tac)
      have hext := forall_lt_succ' i.val (fun k => a.val[k]! = b.val[k]!)
      step*
      split <;> step* <;> refine ⟨by scalar_tac, ?_, by scalar_tac⟩
      all_goals
        rw [show i4.val = i.val + 1 by scalar_tac, hext, hga, hgb]
        simp_all
      all_goals first | (intro _; assumption) | (intro _; rfl) | grind
    · step*
  · exact ⟨hi, hs⟩

@[step]
theorem bytes_equal_spec (a b : Slice U8) : bytes_equal a b ⦃ r => (r = true ↔ a.val = b.val) ⦄ := by
  unfold bytes_equal
  dsimp only
  split
  · simp only [WP.spec_ok, Bool.false_eq_true, false_iff]
    intro h; simp_all [Slice.len]
  · apply WP.spec_mono (bytes_equal_loop_spec a b true 0#usize (by simp) (by simp_all [Slice.len]) (by simp))
    intro r hr; rw [hr]
    have hl : a.val.length = b.val.length := by simp_all [Slice.len]
    constructor
    · intro h; apply List.ext_getElem hl; intro k h1 h2
      have := h k h1
      rwa [getElem!_pos a.val k h1, getElem!_pos b.val k h2] at this
    · intro h k _; rw [h]

/-- The properties a shape or a line may set. -/
def shapeNames : List (List U8) := [
    [102#u8, 105#u8, 108#u8, 108#u8],
    [102#u8, 105#u8, 108#u8, 108#u8, 45#u8, 111#u8, 112#u8, 97#u8, 99#u8, 105#u8, 116#u8, 121#u8],
    [115#u8, 116#u8, 114#u8, 111#u8, 107#u8, 101#u8],
    [115#u8, 116#u8, 114#u8, 111#u8, 107#u8, 101#u8, 45#u8, 119#u8, 105#u8, 100#u8, 116#u8, 104#u8],
    [115#u8, 116#u8, 114#u8, 111#u8, 107#u8, 101#u8, 45#u8, 100#u8, 97#u8, 115#u8, 104#u8, 97#u8, 114#u8, 114#u8, 97#u8, 121#u8],
    [115#u8, 116#u8, 114#u8, 111#u8, 107#u8, 101#u8, 45#u8, 100#u8, 97#u8, 115#u8, 104#u8, 111#u8, 102#u8, 102#u8, 115#u8, 101#u8, 116#u8],
    [115#u8, 116#u8, 114#u8, 111#u8, 107#u8, 101#u8, 45#u8, 108#u8, 105#u8, 110#u8, 101#u8, 99#u8, 97#u8, 112#u8],
    [115#u8, 116#u8, 114#u8, 111#u8, 107#u8, 101#u8, 45#u8, 108#u8, 105#u8, 110#u8, 101#u8, 106#u8, 111#u8, 105#u8, 110#u8],
    [115#u8, 116#u8, 114#u8, 111#u8, 107#u8, 101#u8, 45#u8, 111#u8, 112#u8, 97#u8, 99#u8, 105#u8, 116#u8, 121#u8],
    [111#u8, 112#u8, 97#u8, 99#u8, 105#u8, 116#u8, 121#u8],
    [114#u8, 120#u8],
    [114#u8, 121#u8]]

/-- The properties a label may set. -/
def textNames : List (List U8) := [
    [99#u8, 111#u8, 108#u8, 111#u8, 114#u8],
    [102#u8, 111#u8, 110#u8, 116#u8, 45#u8, 115#u8, 105#u8, 122#u8, 101#u8],
    [102#u8, 111#u8, 110#u8, 116#u8, 45#u8, 102#u8, 97#u8, 109#u8, 105#u8, 108#u8, 121#u8],
    [102#u8, 111#u8, 110#u8, 116#u8, 45#u8, 119#u8, 101#u8, 105#u8, 103#u8, 104#u8, 116#u8],
    [102#u8, 111#u8, 110#u8, 116#u8, 45#u8, 115#u8, 116#u8, 121#u8, 108#u8, 101#u8],
    [116#u8, 101#u8, 120#u8, 116#u8, 45#u8, 100#u8, 101#u8, 99#u8, 111#u8, 114#u8, 97#u8, 116#u8, 105#u8, 111#u8, 110#u8],
    [108#u8, 101#u8, 116#u8, 116#u8, 101#u8, 114#u8, 45#u8, 115#u8, 112#u8, 97#u8, 99#u8, 105#u8, 110#u8, 103#u8],
    [119#u8, 111#u8, 114#u8, 100#u8, 45#u8, 115#u8, 112#u8, 97#u8, 99#u8, 105#u8, 110#u8, 103#u8],
    [111#u8, 112#u8, 97#u8, 99#u8, 105#u8, 116#u8, 121#u8]]

theorem names_spell :
    shapeNames.map (·.map (·.val)) = ["fill".toList.map Char.toNat, "fill-opacity".toList.map Char.toNat, "stroke".toList.map Char.toNat, "stroke-width".toList.map Char.toNat, "stroke-dasharray".toList.map Char.toNat, "stroke-dashoffset".toList.map Char.toNat, "stroke-linecap".toList.map Char.toNat, "stroke-linejoin".toList.map Char.toNat, "stroke-opacity".toList.map Char.toNat, "opacity".toList.map Char.toNat, "rx".toList.map Char.toNat, "ry".toList.map Char.toNat] ∧
    textNames.map (·.map (·.val)) = ["color".toList.map Char.toNat, "font-size".toList.map Char.toNat, "font-family".toList.map Char.toNat, "font-weight".toList.map Char.toNat, "font-style".toList.map Char.toNat, "text-decoration".toList.map Char.toNat, "letter-spacing".toList.map Char.toNat, "word-spacing".toList.map Char.toNat, "opacity".toList.map Char.toNat] := by
  decide

/-- **Allowed names are inert.** No allowed property name holds `:` or `;`, so the premises of
`declarations_split` and `piece_unique` hold for every property `resolve_style` writes. -/
theorem allowed_names_safe : ∀ n ∈ shapeNames ++ textNames, 58#u8 ∉ n ∧ 59#u8 ∉ n := by
  decide

/-- **Shape properties.** The kernel accepts exactly the names in `shapeNames`. -/
@[step]
theorem is_shape_property_spec (prop : Slice U8) :
    is_shape_property prop ⦃ r => (r = true ↔ prop.val ∈ shapeNames) ⦄ := by
  unfold is_shape_property
  step*
  all_goals simp_all [shapeNames]

/-- **Text properties.** The kernel accepts exactly the names in `textNames`. -/
@[step]
theorem is_text_property_spec (prop : Slice U8) :
    is_text_property prop ⦃ r => (r = true ↔ prop.val ∈ textNames) ⦄ := by
  unfold is_text_property
  step*
  all_goals simp_all [textNames]

/-! ## Unicode folding -/

/-- The three bytes are the UTF-8 encoding of U+1680, U+2000 to U+200A, U+2028, U+2029, U+202F,
U+205F or U+3000. -/
def UniSpace3 (a b c : U8) : Prop :=
  (a.val = 225 ∧ b.val = 154 ∧ c.val = 128) ∨
  (a.val = 226 ∧ b.val = 128 ∧ ((128 ≤ c.val ∧ c.val ≤ 138) ∨ c.val = 168 ∨ c.val = 169 ∨ c.val = 175)) ∨
  (a.val = 226 ∧ b.val = 129 ∧ c.val = 159) ∨
  (a.val = 227 ∧ b.val = 128 ∧ c.val = 128)

instance (a b c : U8) : Decidable (UniSpace3 a b c) := by unfold UniSpace3; infer_instance

@[step]
theorem unicode_space3_spec (a b c : U8) : unicode_space3 a b c ⦃ r => (r = true ↔ UniSpace3 a b c) ⦄ := by
  unfold unicode_space3 UniSpace3
  simp only [UScalar.eq_equiv, UScalar.le_equiv, UScalar.ofNatCore_val_eq]
  generalize a.val = x; generalize b.val = y; generalize c.val = z
  rcases (by omega : x = 225 ∨ x = 226 ∨ x = 227 ∨ (x ≠ 225 ∧ x ≠ 226 ∧ x ≠ 227)) with
    rfl | rfl | rfl | ⟨h1, h2, h3⟩
  · simp only [↓reduceIte, Nat.reduceEqDiff, false_and, true_and, or_false]
    split_ifs <;> simp_all
  · simp only [↓reduceIte, Nat.reduceEqDiff, false_and, true_and, false_or, or_false]
    split_ifs <;> simp_all
  · simp only [↓reduceIte, Nat.reduceEqDiff, false_and, true_and, false_or]
    split_ifs <;> simp_all
  · simp [h1, h2, h3]

/-- The length of the Unicode space the list starts with: 2 for U+0085 and U+00A0, 3 for the
others, 0 when it starts with none. -/
def spaceLen : List U8 → Nat
  | a :: b :: rest =>
    if a.val = 194 ∧ (b.val = 133 ∨ b.val = 160) then 2
    else match rest with
      | c :: _ => if UniSpace3 a b c then 3 else 0
      | [] => 0
  | _ => 0

theorem spaceLen_le (l : List U8) : spaceLen l ≤ l.length := by
  match l with
  | [] => simp [spaceLen]
  | [_] => simp [spaceLen]
  | _ :: _ :: [] => simp only [spaceLen]; split <;> simp
  | _ :: _ :: _ :: _ => simp only [spaceLen]; split <;> (try split) <;> simp

/-- The list starts with `ſ` (U+017F). -/
def longS : List U8 → Bool
  | a :: b :: _ => decide (a.val = 197) && decide (b.val = 191)
  | _ => false

theorem longS_len (l : List U8) (h : longS l = true) : 2 ≤ l.length := by
  match l with
  | [] | [_] => simp [longS] at h
  | _ :: _ :: _ => simp

/-- The value with every Unicode space written as a space and `ſ` as `s`. -/
def fold : List U8 → List U8
  | [] => []
  | a :: rest =>
    if 0 < spaceLen (a :: rest) then 32#u8 :: fold ((a :: rest).drop (spaceLen (a :: rest)))
    else if longS (a :: rest) then 115#u8 :: fold (rest.drop 1)
    else a :: fold rest
termination_by l => l.length
decreasing_by all_goals (simp; try omega)

theorem fold_ascii (l : List U8) (h : ∀ c ∈ l, c.val < 128) : fold l = l := by
  induction l with
  | nil => simp [fold]
  | cons a rest ih =>
    have ha := h a (by simp)
    have hs : spaceLen (a :: rest) = 0 := by
      unfold spaceLen; split
      · rename_i b rest' heq; simp only [List.cons.injEq] at heq; obtain ⟨rfl, rfl⟩ := heq
        split
        · omega
        · split
          · split <;> simp_all [UniSpace3] <;> omega
          · rfl
      · rfl
    have hl : longS (a :: rest) = false := by
      unfold longS; split
      · rename_i heq; simp only [List.cons.injEq] at heq; obtain ⟨rfl, -⟩ := heq; simp; omega
      · rfl
    rw [fold]; simp [hs, hl, ih (fun c hc => h c (by simp [hc]))]

theorem spaceLen_drop (l : List U8) (i : Nat) :
    spaceLen (l.drop i) =
      if i + 1 < l.length ∧ l[i]!.val = 194 ∧ (l[i + 1]!.val = 133 ∨ l[i + 1]!.val = 160) then 2
      else if i + 2 < l.length ∧ UniSpace3 l[i]! l[i + 1]! l[i + 2]! then 3 else 0 := by
  by_cases h2 : i + 2 < l.length
  · rw [List.drop_eq_getElem_cons (by omega), List.drop_eq_getElem_cons (by omega),
      List.drop_eq_getElem_cons h2]
    simp [spaceLen, getElem!_pos, h2, show i < l.length by omega, show i + 1 < l.length by omega]
  · by_cases h1 : i + 1 < l.length
    · have he : l.drop i = [l[i], l[i + 1]] := by
        rw [List.drop_eq_getElem_cons (by omega), List.drop_eq_getElem_cons h1]
        simp [show l.length = i + 2 by omega]
      rw [he]; simp [spaceLen, getElem!_pos, h1, h2, show i < l.length by omega]
    · have hl : (l.drop i).length ≤ 1 := by simp; omega
      simp only [h1, h2, false_and, ite_false]
      match hm : l.drop i with
      | [] => rfl
      | [_] => rfl
      | _ :: _ :: _ => simp [hm] at hl

@[step]
theorem unicode_space_len_spec (bytes : Slice U8) (i : Usize) (h : i.val + 2 ≤ Usize.max) :
    unicode_space_len bytes i ⦃ r => r.val = spaceLen (bytes.val.drop i.val) ⦄ := by
  unfold unicode_space_len
  rw [spaceLen_drop]
  by_cases h2 : i.val + 2 < bytes.length
  · rw [getElem!_pos bytes.val i.val (by scalar_tac), getElem!_pos bytes.val (i.val + 1) (by scalar_tac),
      getElem!_pos bytes.val (i.val + 2) (by scalar_tac)]
    simp only [show i.val + 1 < bytes.val.length by scalar_tac, show i.val + 2 < bytes.val.length by scalar_tac,
      true_and]
    step*
    all_goals (simp_all [UScalar.eq_equiv, UniSpace3]; try omega)
  · by_cases h1 : i.val + 1 < bytes.length
    · rw [getElem!_pos bytes.val i.val (by scalar_tac), getElem!_pos bytes.val (i.val + 1) (by scalar_tac)]
      simp only [show i.val + 1 < bytes.val.length by scalar_tac, show ¬ i.val + 2 < bytes.val.length by scalar_tac,
        true_and, false_and, ite_false]
      step*
    · simp only [show ¬ i.val + 1 < bytes.val.length by scalar_tac, show ¬ i.val + 2 < bytes.val.length by scalar_tac,
        false_and, ite_false]
      step*

theorem longS_drop (l : List U8) (i : Nat) :
    longS (l.drop i) = (decide (i + 1 < l.length) && decide (l[i]!.val = 197) && decide (l[i + 1]!.val = 191)) := by
  by_cases h1 : i + 1 < l.length
  · rw [List.drop_eq_getElem_cons (by omega), List.drop_eq_getElem_cons h1]
    simp [longS, getElem!_pos, h1, show i < l.length by omega]
  · have hl : (l.drop i).length ≤ 1 := by simp; omega
    simp only [h1, decide_false, Bool.false_and]
    match hm : l.drop i with
    | [] => rfl
    | [_] => rfl
    | _ :: _ :: _ => simp [hm] at hl

@[step]
theorem long_s_at_spec (bytes : Slice U8) (i : Usize) (h : i.val + 1 ≤ Usize.max) :
    long_s_at bytes i ⦃ r => r = longS (bytes.val.drop i.val) ⦄ := by
  unfold long_s_at
  rw [longS_drop]
  by_cases h1 : i.val + 1 < bytes.length
  · rw [getElem!_pos bytes.val i.val (by scalar_tac), getElem!_pos bytes.val (i.val + 1) (by scalar_tac)]
    simp only [show i.val + 1 < bytes.val.length by scalar_tac, decide_true, Bool.true_and]
    step*
  · simp only [show ¬ i.val + 1 < bytes.val.length by scalar_tac, decide_false, Bool.false_and]
    step*

theorem fold_space (l : List U8) (h : 0 < spaceLen l) : fold l = 32#u8 :: fold (l.drop (spaceLen l)) := by
  match l with
  | [] => simp [spaceLen] at h
  | a :: rest => rw [fold]; simp [h]

theorem fold_longS (l : List U8) (h0 : spaceLen l = 0) (h : longS l = true) :
    fold l = 115#u8 :: fold (l.drop 2) := by
  match l with
  | [] => simp [longS] at h
  | a :: rest => rw [fold]; simp [h0, h]

theorem fold_plain (l : List U8) (i : Nat) (hi : i < l.length) (h0 : spaceLen (l.drop i) = 0)
    (h : longS (l.drop i) = false) : fold (l.drop i) = l[i] :: fold (l.drop (i + 1)) := by
  rw [List.drop_eq_getElem_cons hi] at h0 h ⊢
  rw [fold]; simp only [h0, h, lt_self_iff_false, ite_false, Bool.false_eq_true]

theorem fold_value_loop_spec (bytes : Slice U8) (out : alloc.vec.Vec U8) (i : Usize)
    (hmax : bytes.length + 2 ≤ Usize.max) (hi : i.val ≤ bytes.length) (hlen : out.length ≤ i.val)
    (hout : out.val ++ fold (bytes.val.drop i.val) = fold bytes.val) :
    fold_value_loop bytes out i ⦃ r => r.val = fold bytes.val ⦄ := by
  unfold fold_value_loop
  apply loop.spec_decr_nat (fun p => bytes.length - p.2.val)
    (fun p => p.2.val ≤ bytes.length ∧ p.1.length ≤ p.2.val ∧
      p.1.val ++ fold (bytes.val.drop p.2.val) = fold bytes.val)
  · rintro ⟨out, i⟩ ⟨hi, hlen, hout⟩
    simp only at hi hlen hout
    unfold fold_value_loop.body
    dsimp only
    split
    · have hsl := spaceLen_le (bytes.val.drop i.val)
      simp only [List.length_drop] at hsl
      step*
      · have hsp : 0 < spaceLen (bytes.val.drop i.val) := by scalar_tac
        refine ⟨by scalar_tac, by scalar_tac, ?_, by scalar_tac⟩
        rw [out1_post, show i2.val = i.val + spaceLen (bytes.val.drop i.val) by scalar_tac, ← List.drop_drop,
          ← hout, fold_space _ hsp]
        simp
      · have hs0 : spaceLen (bytes.val.drop i.val) = 0 := by scalar_tac
        have hl2 := longS_len _ (by rw [← b_post]; assumption)
        simp only [List.length_drop] at hl2
        step*
        refine ⟨by scalar_tac, by scalar_tac, ?_, by scalar_tac⟩
        rw [out1_post, show i2.val = i.val + 2 by scalar_tac, ← List.drop_drop, ← hout,
          fold_longS _ hs0 (by rw [← b_post]; assumption)]
        simp
      · have hs0 : spaceLen (bytes.val.drop i.val) = 0 := by scalar_tac
        step*
        refine ⟨by scalar_tac, by scalar_tac, ?_, by scalar_tac⟩
        rw [out1_post, show i3.val = i.val + 1 by scalar_tac, ← hout,
          fold_plain _ _ (by scalar_tac) hs0 (by simp_all), i2_post]
        simp
    · step*
      have : bytes.val.drop i.val = [] := by simp; scalar_tac
      simp_all [fold]
  · exact ⟨hi, hlen, hout⟩

/-- **Folding.** `fold_value` writes exactly `fold` of its input. -/
@[step]
theorem fold_value_spec (bytes : Slice U8) (hmax : bytes.length + 2 ≤ Usize.max) :
    fold_value bytes ⦃ r => r.val = fold bytes.val ⦄ := by
  unfold fold_value
  apply fold_value_loop_spec bytes _ _ hmax <;> simp

/-! ## Rejected values -/

theorem is_ascii_loop_spec (bytes : Slice U8) (ascii : Bool) (i : Usize) (hi : i.val ≤ bytes.length)
    (ha : ascii = true ↔ ∀ k < i.val, bytes.val[k]!.val < 128) :
    is_ascii_loop bytes ascii i ⦃ r => r = true ↔ ∀ k < bytes.length, bytes.val[k]!.val < 128 ⦄ := by
  unfold is_ascii_loop
  apply loop.spec_decr_nat (fun p => bytes.length - p.2.val)
    (fun p => p.2.val ≤ bytes.length ∧ (p.1 = true ↔ ∀ k < p.2.val, bytes.val[k]!.val < 128))
  · rintro ⟨ascii, i⟩ ⟨hi, ha⟩
    simp only at hi ha
    unfold is_ascii_loop.body
    dsimp only
    split
    · have hg : bytes.val[i.val]! = bytes.val[i.val] := getElem!_pos bytes.val i.val (by scalar_tac)
      have hext := forall_lt_succ' i.val (fun k => bytes.val[k]!.val < 128)
      step*
      split <;> step* <;> refine ⟨by scalar_tac, ?_, by scalar_tac⟩
      all_goals
        rw [show i3.val = i.val + 1 by scalar_tac, hext, hg]
        simp_all [UScalar.le_equiv]
      all_goals (intro _; assumption)
    · step*
  · exact ⟨hi, ha⟩

@[step]
theorem is_ascii_spec (bytes : Slice U8) :
    is_ascii bytes ⦃ r => r = true ↔ ∀ c ∈ bytes.val, c.val < 128 ⦄ := by
  unfold is_ascii
  apply WP.spec_mono (is_ascii_loop_spec bytes true 0#usize (by simp) (by simp))
  intro r hr; rw [hr]
  constructor
  · intro h c hc
    obtain ⟨k, hk, rfl⟩ := List.getElem_of_mem hc
    have := h k hk; rwa [getElem!_pos bytes.val k hk] at this
  · intro h k hk; rw [getElem!_pos bytes.val k hk]; exact h _ (List.getElem_mem hk)

/-- No byte of the value is an ASCII character XML forbids, and no U+FFFE or U+FFFF starts
anywhere. -/
def XmlClean (l : List U8) : Prop := ∀ k < l.length, ¬ InvalidXml l[k]! ∧ NonChar (l.drop k) = false

theorem has_invalid_xml_loop_spec (bytes : Slice U8) (found : Bool) (i : Usize)
    (hmax : bytes.length + 2 ≤ Usize.max) (hi : i.val ≤ bytes.length)
    (hf : found = true ↔ ∃ k < i.val, InvalidXml bytes.val[k]! ∨ NonChar (bytes.val.drop k) = true) :
    has_invalid_xml_loop bytes found i ⦃ r =>
      r = true ↔ ∃ k < bytes.length, InvalidXml bytes.val[k]! ∨ NonChar (bytes.val.drop k) = true ⦄ := by
  unfold has_invalid_xml_loop
  apply loop.spec_decr_nat (fun p => bytes.length - p.2.val)
    (fun p => p.2.val ≤ bytes.length ∧
      (p.1 = true ↔ ∃ k < p.2.val, InvalidXml bytes.val[k]! ∨ NonChar (bytes.val.drop k) = true))
  · rintro ⟨found, i⟩ ⟨hi, hf⟩
    simp only at hi hf
    unfold has_invalid_xml_loop.body
    dsimp only
    split
    · have hg : bytes.val[i.val]! = bytes.val[i.val] := getElem!_pos bytes.val i.val (by scalar_tac)
      have hext : (∃ k < i.val + 1, InvalidXml bytes.val[k]! ∨ NonChar (bytes.val.drop k) = true) ↔
          (∃ k < i.val, InvalidXml bytes.val[k]! ∨ NonChar (bytes.val.drop k) = true) ∨
            InvalidXml bytes.val[i.val]! ∨ NonChar (bytes.val.drop i.val) = true := by
        constructor
        · rintro ⟨k, hk, h⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hk | hk
          · exact Or.inl ⟨k, hk, h⟩
          · subst hk; exact Or.inr h
        · rintro (⟨k, hk, h⟩ | h)
          · exact ⟨k, by omega, h⟩
          · exact ⟨i.val, by omega, h⟩
      step*
      apply WP.spec_bind (Pₘ := fun r => (r = true ↔ found = true ∨ InvalidXml bytes.val[i.val]! ∨
        NonChar (bytes.val.drop i.val) = true))
      · split
        · simp only [WP.spec_ok, true_iff, hg]
          rename_i hb
          exact Or.inr (Or.inl (by have := b_post.mp hb; rw [i2_post] at this; exact this))
        · step*
          all_goals first
            | (simp only [WP.spec_ok, true_iff]; exact Or.inr (Or.inr (by simp_all)))
            | (have nb : ¬ InvalidXml bytes.val[i.val] := fun h => by
                 have := b_post.mpr (by rw [i2_post]; exact h); simp_all
               rw [hg]
               constructor
               · exact Or.inl
               · rintro (h | h | h)
                 · exact h
                 · exact absurd h nb
                 · simp_all)
      · intro found1 hf1
        step*
        refine ⟨by scalar_tac, ?_, by scalar_tac⟩
        rw [show i3.val = i.val + 1 by scalar_tac, hext, hf1, hf]
    · step*
  · exact ⟨hi, hf⟩

@[step]
theorem has_invalid_xml_spec (bytes : Slice U8) (hmax : bytes.length + 2 ≤ Usize.max) :
    has_invalid_xml bytes ⦃ r => (r = true ↔ ¬ XmlClean bytes.val) ⦄ := by
  unfold has_invalid_xml
  apply WP.spec_mono (has_invalid_xml_loop_spec bytes false 0#usize hmax (by simp) (by simp))
  intro r hr; rw [hr]
  unfold XmlClean
  constructor
  · rintro ⟨k, hk, h⟩ hc; have := hc k hk; rcases h with h | h <;> simp_all
  · intro h; by_contra hn; apply h; intro k hk
    exact ⟨fun hx => hn ⟨k, hk, Or.inl hx⟩, by
      cases hc : NonChar (bytes.val.drop k)
      · rfl
      · exact absurd ⟨k, hk, Or.inr hc⟩ hn⟩

/-- The value has no byte that breaks a declaration and no denied pattern anywhere. -/
def SafeValue (l : List U8) : Prop := ∀ k < l.length, ¬ Breaks l[k]! ∧ ¬ DeniedAt l k

theorem unsafe_value_iff (bytes : Slice U8) :
    unsafe_value bytes ⦃ r => (r = true ↔ ¬ SafeValue bytes.val) ⦄ := by
  apply WP.spec_mono (unsafe_value_spec bytes)
  intro r hr; rw [hr]; unfold SafeValue
  constructor
  · rintro ⟨k, hk, h⟩ hs; have := hs k hk; tauto
  · intro h; by_contra hn; apply h; intro k hk
    exact ⟨fun hb => hn ⟨k, hk, Or.inl hb⟩, fun hd => hn ⟨k, hk, Or.inr hd⟩⟩

/-- **Rejected values.** `reject_value` refuses a value exactly when it is empty, when the filter
rejects it, when it holds a character XML forbids, or when the filter rejects it after folding. -/
theorem reject_value_spec (bytes : Slice U8) (hmax : bytes.length + 2 ≤ Usize.max) :
    reject_value bytes ⦃ r => (r = true ↔ bytes.val = [] ∨ ¬ SafeValue bytes.val ∨
      ¬ XmlClean bytes.val ∨ ¬ SafeValue (fold bytes.val)) ⦄ := by
  unfold reject_value
  have hu := unsafe_value_iff bytes
  step*
  · simp only [true_iff]; left; simp_all [Slice.length]
  · have hne : bytes.val ≠ [] := by intro h; simp_all [Slice.length]
    rw [fold_ascii _ (b3_post.mp (by assumption))]
    simp_all
  · have hne : bytes.val ≠ [] := by intro h; simp_all [Slice.length]
    apply WP.spec_mono (unsafe_value_iff folded.deref)
    intro r hr; rw [hr]
    simp only [alloc.vec.Vec.deref, folded_post]
    simp_all

/-- **Kept values are safe.** A value `resolve_style` keeps is not empty, has no byte that
breaks a declaration and no denied pattern, neither as written nor after folding Unicode spaces
and `ſ`, and holds no character XML forbids. -/
theorem reject_value_safe (bytes : Slice U8) (hmax : bytes.length + 2 ≤ Usize.max) :
    reject_value bytes ⦃ r => r = false → bytes.val ≠ [] ∧ SafeValue bytes.val ∧
      XmlClean bytes.val ∧ SafeValue (fold bytes.val) ⦄ := by
  apply WP.spec_mono (reject_value_spec bytes hmax)
  intro r hr hf
  rw [hf] at hr
  simp only [Bool.false_eq_true, false_iff, not_or, not_not] at hr
  exact hr

end pelers.kernel.style
