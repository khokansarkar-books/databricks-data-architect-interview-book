#!/usr/bin/env bash
# Databricks Data Architect Interview Guide, January 2027 edition
# Q33. What are workspace-catalog bindings, and when do you use them?
# Listing as printed in the book. Object names are fictional; change them for your workspace.

databricks catalogs update sales_prod --isolation-mode ISOLATED
databricks workspace-bindings update-bindings catalog sales_prod --json '{
  "add": [{"workspace_id": 1111, "binding_type": "BINDING_TYPE_READ_WRITE"},
          {"workspace_id": 2222, "binding_type": "BINDING_TYPE_READ_ONLY"}]
}'
