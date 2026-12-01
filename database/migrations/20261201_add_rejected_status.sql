USE coal_tracker;
ALTER TABLE shipments
  MODIFY status ENUM('Pending','In Transit','Delivered','Delayed','Rejected')
  NOT NULL DEFAULT 'Pending';
