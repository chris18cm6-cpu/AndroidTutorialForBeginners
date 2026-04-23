def valid_action: . == "create_file" or . == "edit_file" or . == "backup_file" or . == "create_script";

def valid_step:
  type == "object"
  and (.action? | type == "string" and valid_action)
  and (.target? | type == "string" and length > 0)
  and (
    if .action == "backup_file" then
      (.content? == null or (.content | type == "string"))
    else
      (.content? | type == "string")
    end
  );

def valid_plan:
  type == "object"
  and (
    (has("steps") and (.steps | type == "array" and length > 0 and all(.[]; valid_step)))
    or
    ((has("steps") | not) and valid_step)
  )
  and (
    (.next? == null) or (.next == "continue" or .next == "stop")
  );

valid_plan
