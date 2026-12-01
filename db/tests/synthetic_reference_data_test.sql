-- Synthetic integration-test fixture for the public demonstration repository.
-- All identifiers and values below are fictitious.

BEGIN;

TRUNCATE TABLE ref_document_type, ref_document_reason, ref_department CASCADE;

INSERT INTO ref_document_type (id, name) VALUES
  (1, 'Demo document type A'),
  (2, 'Demo document type B');

INSERT INTO ref_document_reason (id, name) VALUES
  (1, 'Demo reason A'),
  (2, 'Demo reason B');

INSERT INTO ref_department (id, code, name, region_code, region_name) VALUES
  (1, 'TEST-001', 'Demo department A', '00', 'Demo region'),
  (2, 'TEST-002', 'Demo department B', '00', 'Demo region');

-- Validate reference data without inserting person, passport, address or MRZ data.
DO $$
BEGIN
  IF (SELECT COUNT(*) FROM ref_document_type) <> 2 THEN
    RAISE EXCEPTION 'Synthetic document-type fixture validation failed';
  END IF;

  IF (SELECT COUNT(*) FROM ref_document_reason) <> 2 THEN
    RAISE EXCEPTION 'Synthetic reason fixture validation failed';
  END IF;

  IF (SELECT COUNT(*) FROM ref_department) <> 2 THEN
    RAISE EXCEPTION 'Synthetic department fixture validation failed';
  END IF;
END $$;

ROLLBACK;
