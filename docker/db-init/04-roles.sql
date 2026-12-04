-- Papéis exigidos pela API: sem HOST o cadastro de host falha.
INSERT INTO "AspNetRoles" ("Id","Name","NormalizedName") VALUES
  (gen_random_uuid()::text, 'HOST',  'HOST'),
  (gen_random_uuid()::text, 'ADMIN', 'ADMIN')
ON CONFLICT DO NOTHING;
