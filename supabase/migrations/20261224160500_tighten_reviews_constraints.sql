-- Tighten validation constraints and RLS policy for public.reviews.
-- Constraints are added as NOT VALID so existing rows do not block migration
-- rollout; they are enforced immediately for all new INSERT and UPDATE rows.
-- Run `ALTER TABLE public.reviews VALIDATE CONSTRAINT <name>;` once existing
-- rows have been verified.

ALTER TABLE public.reviews
  ADD CONSTRAINT reviews_name_length_check
    CHECK (char_length(btrim(name)) BETWEEN 1 AND 100) NOT VALID,
  ADD CONSTRAINT reviews_feedback_length_check
    CHECK (char_length(btrim(feedback)) BETWEEN 1 AND 1000) NOT VALID,
  ADD CONSTRAINT reviews_rating_not_null_check
    CHECK (rating IS NOT NULL AND rating BETWEEN 1 AND 5) NOT VALID;

DROP POLICY IF EXISTS "Anyone can submit reviews" ON public.reviews;

CREATE POLICY "Anyone can submit reviews"
  ON public.reviews
  FOR INSERT
  WITH CHECK (
    char_length(btrim(name)) BETWEEN 1 AND 100
    AND char_length(btrim(feedback)) BETWEEN 1 AND 1000
    AND class BETWEEN 9 AND 12
    AND rating BETWEEN 1 AND 5
  );
