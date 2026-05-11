#!/bin/bash
BACKUP_DIR="/home/chadh/survivaltools/Atomic-CRM/backups"
TIMESTAMP=\$(date +%F_%H-%M-%S)
FILENAME="atomic_crm_data_\${TIMESTAMP}.sql"
mkdir -p "\$BACKUP_DIR"
npx supabase db dump --local --data-only > "\${BACKUP_DIR}/\${FILENAME}"
